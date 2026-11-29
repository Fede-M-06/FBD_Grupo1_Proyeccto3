import os
from datetime import datetime, timedelta, timezone
from typing import Optional

from fastapi import FastAPI, HTTPException, Query
from pydantic import BaseModel
import certifi
from pymongo import MongoClient
from pymongo.errors import DuplicateKeyError, WriteError

MONGO_URI = os.getenv("MONGO_URI")
if not MONGO_URI:
    raise RuntimeError("Falta la variable de entorno MONGO_URI")
cliente = MongoClient(MONGO_URI, tlsCAFile=certifi.where())
db = cliente["wheels_alpes"]
resenas = db["resenas"]
calificaciones = db["calificaciones"]
ESTADOS_VISIBLES = ["publicada", "destacada"]
app = FastAPI(title="Wheels Alpes - Resenas y calificaciones")

# modelos de entrada
class ResenaNueva(BaseModel):
    id_viaje: int
    documento_conductor: str
    documento_pasajero: str
    nombre_pasajero: str
    calificacion: int
    comentario: str
    
class ResenaEditada(BaseModel):
    calificacion: int
    comentario: str
    
class CalificacionNueva(BaseModel):
    id_viaje: int
    documento_conductor: str
    documento_pasajero: str
    puntuacion: int
    comentario: Optional[str] = None
    
class RespuestaNueva(BaseModel):
    documento_conductor: str
    texto: str

class AccionConductor(BaseModel):
    documento_conductor: str

def ahora():
    return datetime.now(timezone.utc)
def a_fecha(texto: str):
    try:
        return datetime.strptime(texto, "%Y-%m-%d")
    except ValueError:
        raise HTTPException(status_code=400, detail="Formato de fecha inválido. Use AAAA-MM-DD.")
def a_lista(texto: str):
    lista = []
    for parte in texto.split(","):
        if parte != "":
            lista.append(parte)
    return lista
def ejecutar_escritura(operacion):
    try:
        return operacion()
    except DuplicateKeyError:
        raise HTTPException(status_code=400, detail="Registro duplicado.")
    except WriteError as e:
        if e.code == 121:  
             raise HTTPException(status_code = 400, detail="El documento no cumple el esquema de validacion de MongoDB")
        raise HTTPException(status_code=500,  detail="Reseña no encontrada o no se puede modificar")
    
def exigir_modificado(resultado):
    if resultado.matched_count == 0:
        raise HTTPException(status_code=404, detail="Reseña no encontrada o no se puede modificar")
@app.get("/")
def estado_api():
    return {"estado": "ok"}
    
#/RF 1
@app.post("/resenas", status_code=201)
def crear_resenas(r: ResenaNueva):
    documento = r.model_dump()
    documento["fecha_creacion"] = ahora()
    documento["estado"] = "publicada"
    documento["votos_utiles"] = 0
    ejecutar_escritura(lambda: resenas.insert_one(documento))
    return {"mensaje": "Reseña creada", "id_viaje": r.id_viaje, "documento_pasajero": r.documento_pasajero}
#RF 2
@app.put("/resenas/{id_viaje}/{documento_pasajero}")
def editar_resena(id_viaje: int, documento_pasajero: str, cambios: ResenaEditada):
    filtro = {"id_viaje": id_viaje, "documento_pasajero": documento_pasajero, "estado": {"$ne": "eliminada"}}
    nuevo = {"$set": {"calificacion": cambios.calificacion, "comentario": cambios.comentario}}
    resultado = ejecutar_escritura(lambda: resenas.update_one(filtro, nuevo))
    exigir_modificado(resultado)
    return {"mensaje": "Reseña editada"}
#rf 3
@app.delete("/resenas/{id_viaje}/{documento_pasajero}/eliminar")
def eliminar_resena(id_viaje: int, documento_pasajero: str):
    filtro = {"id_viaje": id_viaje, "documento_pasajero": documento_pasajero, "estado": {"$ne": "eliminada"}}
    nuevo = {"$set": {"estado": "eliminada", "fecha_eliminacion": ahora()}}
    resultado = ejecutar_escritura(lambda: resenas.update_one(filtro, nuevo))
    exigir_modificado(resultado)
    return {"mensaje": "Reseña eliminada"}
#rf4
@app.get("/conductores/{documento_conductor}/resenas")
def resumen_de_conductor(documento_conductor: str,orden: str = "fecha", pagina: int = Query(1, ge=1), tamano: int = Query(10, ge=1, le=100)):
    filtro = {"documento_conductor": documento_conductor, "estado": {"$in": ESTADOS_VISIBLES}}
    campo = "fecha_creacion"
    if orden == "utilidad":
        campo = "votos_utiles"
    proyeccion = {"_id": 0, "id_viaje": 1, "documento_pasajero": 1, "nombre_pasajero": 1,
                  "fecha_creacion": 1, "calificacion": 1, "comentario": 1,
                  "votos_utiles": 1, "estado": 1, "respuesta": 1}
    total = resenas.count_documents(filtro)
    cursor = resenas.find(filtro, proyeccion).sort(campo, -1).skip((pagina - 1) * tamano).limit(tamano)
    return {"total": total, "pagina": pagina, "resenas": list(cursor)}

#rf 5
@app.get("/pasajeros/{documento_pasajero}/resenas")
def historial_pasajero(documento_pasajero: str):
    pipeline = [
        {"$match": {"documento_pasajero": documento_pasajero}},
        {"$sort": {"fecha_creacion": -1}},
        {"$project": {
            "_id": 0,
            "id_viaje": 1,
            "documento_conductor": 1,
            "fecha_creacion": 1,
            "estado": 1,
            "calificacion": 1,
            "comentario": 1,
            "tiene_respuesta": {"$eq": [{"$type": "$respuesta"}, "object"]}
        }}
    ]
    return list(resenas.aggregate(pipeline))
#rf6
@app.post("/calificaciones", status_code=201)
def crear_calificacion(c: CalificacionNueva):
    documento = c.model_dump()
    if documento["comentario"] is None:
        del documento["comentario"]
    documento["fecha"] = ahora()
    ejecutar_escritura(lambda: calificaciones.insert_one(documento))
    return {"mensaje": "Calificación registrada", "id_viaje": c.id_viaje, "documento_pasajero": c.documento_pasajero}
#rf7
@app.put("/resenas/{id_viaje}/{documento_pasajero}/respuesta")
def responder_resena(id_viaje: int, documento_pasajero: str, r: RespuestaNueva):
    filtro = {"id_viaje": id_viaje, "documento_pasajero": documento_pasajero,
              "documento_conductor": r.documento_conductor, "estado": {"$ne": "eliminada"}}
    nuevo = {"$set": {"respuesta": {"texto": r.texto, "fecha": ahora()}}}
    resultado = ejecutar_escritura(lambda: resenas.update_one(filtro, nuevo))
    exigir_modificado(resultado)
    return {"mensaje": "Respuesta guardada"}
#rf8
@app.put("/resenas/{id_viaje}/{documento_pasajero}/eliminar-conductor")
def eliminar_resena_conductor(id_viaje: int, documento_pasajero: str, a: AccionConductor):
    filtro = {"id_viaje": id_viaje, "documento_pasajero": documento_pasajero,
              "documento_conductor": a.documento_conductor, "estado": {"$ne": "eliminada"}}
    nuevo = {"$set": {"estado": "eliminada", "fecha_eliminacion": ahora()}}
    resultado = ejecutar_escritura(lambda: resenas.update_one(filtro, nuevo))
    exigir_modificado(resultado)
    return {"mensaje": "Reseña eliminada por el conductor"}
#rf9
@app.get("/conductores/{documento_conductor}/historial")
def historial_conductor(documento_conductor: str, orden: str = "fecha"):
    campo = "fecha_creacion"
    if orden == "calificacion":
        campo = "calificacion"
    pipeline = [
        {"$match": {"documento_conductor": documento_conductor}},
        {"$sort": {campo: -1}},
        {"$project": {
            "_id": 0,
            "id_viaje": 1,
            "documento_pasajero": 1,
            "nombre_pasajero": 1,
            "fecha_creacion": 1,
            "estado": 1,
            "calificacion": 1,
            "comentario": 1,
            "tiene_respuesta": {"$eq": [{"$type": "$respuesta"}, "object"]}
        }}
    ]
    return list(resenas.aggregate(pipeline))
#mas del esquema
@app.put("/resenas/{id_viaje}/{documento_pasajero}/util")
def marcar_util(id_viaje: int, documento_pasajero: str):
    filtro = {"id_viaje": id_viaje, "documento_pasajero": documento_pasajero,
              "estado": {"$in": ESTADOS_VISIBLES}}
    resultado = ejecutar_escritura(lambda: resenas.update_one(filtro, {"$inc": {"votos_utiles": 1}}))
    exigir_modificado(resultado)
    return {"mensaje": "Reseña marcada como util"}


@app.put("/resenas/{id_viaje}/{documento_pasajero}/destacar")
def destacar_resena(id_viaje: int, documento_pasajero: str, a: AccionConductor):
    filtro = {"id_viaje": id_viaje, "documento_pasajero": documento_pasajero,
              "documento_conductor": a.documento_conductor, "estado": "publicada"}
    resultado = ejecutar_escritura(lambda: resenas.update_one(filtro, {"$set": {"estado": "destacada"}}))
    exigir_modificado(resultado)
    return {"mensaje": "Reseña destacada"}
#rfc1
@app.get("/rfc1")
def rfc1_top_conductores(desde: str, hasta: str, conductores: Optional[str] = None):
    inicio = a_fecha(desde)
    fin = a_fecha(hasta) + timedelta(days=1)
    filtro = {"estado": {"$in": ESTADOS_VISIBLES}, "fecha_creacion": {"$gte": inicio, "$lt": fin}}
    if conductores:
        filtro["documento_conductor"] = {"$in": a_lista(conductores)}
    pipeline = [
        {"$match": filtro},
        {"$group": {
            "_id": "$documento_conductor",
            "calificacion_promedio": {"$avg": "$calificacion"},
            "total_resenas": {"$sum": 1},
            "viajes": {"$addToSet": "$id_viaje"}
        }},
        {"$project": {
            "_id": 0,
            "documento_conductor": "$_id",
            "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]},
            "total_resenas": 1,
            "viajes_con_resena": {"$size": "$viajes"}
        }},
        {"$sort": {"calificacion_promedio": -1, "total_resenas": -1}},
        {"$limit": 10}
    ]
    return list(resenas.aggregate(pipeline))
#rfc2
@app.get("/rfc2/{documento_conductor}")
def rfc2_evolucion(documento_conductor: str, anio: int):
    pipeline = [
        {"$match": {
            "documento_conductor": documento_conductor,
            "estado": {"$in": ESTADOS_VISIBLES},
            "fecha_creacion": {"$gte": datetime(anio, 1, 1), "$lt": datetime(anio + 1, 1, 1)}
        }},
        {"$group": {
            "_id": {"anio": {"$year": "$fecha_creacion"}, "mes": {"$month": "$fecha_creacion"}},
            "promedio": {"$avg": "$calificacion"},
            "total_resenas": {"$sum": 1}
        }},
        {"$sort": {"_id.anio": 1, "_id.mes": 1}},
        {"$project": {
            "_id": 0,
            "anio": "$_id.anio",
            "mes": "$_id.mes",
            "promedio": {"$round": ["$promedio", 2]},
            "total_resenas": 1
        }}
    ]
    return list(resenas.aggregate(pipeline))
#rfc3
@app.get("/rfc3")
def rfc3_comparativo(conductores: str):
    filtro = {"documento_conductor": {"$in": a_lista(conductores)}, "estado": {"$in": ESTADOS_VISIBLES}}
    pipeline = [
        {"$match": filtro},
        {"$group": {
            "_id": "$documento_conductor",
            "calificacion_promedio": {"$avg": "$calificacion"},
            "total_resenas": {"$sum": 1},
            "resenas_con_respuesta": {
                "$sum": {"$cond": [{"$eq": [{"$type": "$respuesta"}, "object"]}, 1, 0]}
            }
        }},
        {"$lookup": {
            "from": "resenas",
            "pipeline": [
                {"$match": filtro},
                {"$group": {"_id": None, "promedio": {"$avg": "$calificacion"}}}
            ],
            "as": "universidad"
        }},
        {"$addFields": {"promedio_universidad": {"$first": "$universidad.promedio"}}},
        {"$project": {
            "_id": 0,
            "documento_conductor": "$_id",
            "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]},
            "total_resenas": 1,
            "porcentaje_respuesta": {
                "$round": [{"$multiply": [{"$divide": ["$resenas_con_respuesta", "$total_resenas"]}, 100]}, 1]
            },
            "promedio_universidad": {"$round": ["$promedio_universidad", 2]},
            "bajo_el_promedio": {"$lt": ["$calificacion_promedio", "$promedio_universidad"]}
        }},
        {"$sort": {"calificacion_promedio": 1}}
    ]
    return list(resenas.aggregate(pipeline))
#rfa1
@app.get("/rfa1/{documento_conductor}")
def rfa1_tablero_conductor(documento_conductor: str, desde: str, hasta: str):
    inicio = a_fecha(desde)
    fin = a_fecha(hasta) + timedelta(days=1)

    no_eliminada = {"$ne": ["$estado", "eliminada"]}
    tiene_respuesta = {"$eq": [{"$type": "$respuesta"}, "object"]}

    pipeline_resumen = [
        {"$match": {"documento_conductor": documento_conductor,
                    "fecha_creacion": {"$gte": inicio, "$lt": fin}}},
        {"$group": {
            "_id": None,
            "total_resenas": {"$sum": {"$cond": [no_eliminada, 1, 0]}},
            "calificacion_promedio": {"$avg": {"$cond": [no_eliminada, "$calificacion", "$$REMOVE"]}},
            "resenas_respondidas": {"$sum": {"$cond": [{"$and": [no_eliminada, tiene_respuesta]}, 1, 0]}},
            "resenas_eliminadas": {"$sum": {"$cond": [{"$eq": ["$estado", "eliminada"]}, 1, 0]}}
        }},
        {"$project": {
            "_id": 0,
            "total_resenas": 1,
            "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]},
            "porcentaje_respondidas": {
                "$cond": [
                    {"$eq": ["$total_resenas", 0]},
                    0,
                    {"$round": [{"$multiply": [{"$divide": ["$resenas_respondidas", "$total_resenas"]}, 100]}, 1]}
                ]
            },
            "resenas_eliminadas": 1
        }}
    ]

    pipeline_evolucion = [
        {"$match": {"documento_conductor": documento_conductor,
                    "estado": {"$ne": "eliminada"},
                    "fecha_creacion": {"$gte": inicio, "$lt": fin}}},
        {"$group": {
            "_id": {"anio": {"$year": "$fecha_creacion"}, "mes": {"$month": "$fecha_creacion"}},
            "promedio": {"$avg": "$calificacion"},
            "total_resenas": {"$sum": 1}
        }},
        {"$sort": {"_id.anio": 1, "_id.mes": 1}},
        {"$project": {
            "_id": 0,
            "anio": "$_id.anio",
            "mes": "$_id.mes",
            "promedio": {"$round": ["$promedio", 2]},
            "total_resenas": 1
        }}
    ]

    resumen = list(resenas.aggregate(pipeline_resumen))
    evolucion = list(resenas.aggregate(pipeline_evolucion))
    primero = None
    if len(resumen) > 0:
        primero = resumen[0]
    return {"resumen": primero, "evolucion": evolucion}
#rfa2
@app.get("/rfa2/{documento_pasajero}")
def rfa2_tablero_pasajero(documento_pasajero: str, desde: str, hasta: str):
    inicio = a_fecha(desde)
    fin = a_fecha(hasta) + timedelta(days=1)

    pipeline_escritas = [
        {"$match": {"documento_pasajero": documento_pasajero,
                    "estado": {"$ne": "eliminada"},
                    "fecha_creacion": {"$gte": inicio, "$lt": fin}}},
        {"$group": {
            "_id": None,
            "total_resenas_escritas": {"$sum": 1},
            "promedio_otorgado": {"$avg": "$calificacion"},
            "resenas_con_respuesta": {
                "$sum": {"$cond": [{"$eq": [{"$type": "$respuesta"}, "object"]}, 1, 0]}
            }
        }},
        {"$project": {
            "_id": 0,
            "total_resenas_escritas": 1,
            "promedio_otorgado": {"$round": ["$promedio_otorgado", 2]},
            "resenas_con_respuesta": 1
        }}
    ]

    pipeline_recibidas = [
        {"$match": {"documento_pasajero": documento_pasajero,
                    "fecha": {"$gte": inicio, "$lt": fin}}},
        {"$group": {
            "_id": None,
            "total_calificaciones_recibidas": {"$sum": 1},
            "promedio_recibido": {"$avg": "$puntuacion"}
        }},
        {"$project": {
            "_id": 0,
            "total_calificaciones_recibidas": 1,
            "promedio_recibido": {"$round": ["$promedio_recibido", 2]}
        }}
    ]

    escritas = list(resenas.aggregate(pipeline_escritas))
    recibidas = list(calificaciones.aggregate(pipeline_recibidas))
    r1 = None
    r2 = None
    if len(escritas) > 0:
        r1 = escritas[0]
    if len(recibidas) > 0:
        r2 = recibidas[0]
    return {"resenas_escritas": r1, "calificaciones_recibidas": r2}