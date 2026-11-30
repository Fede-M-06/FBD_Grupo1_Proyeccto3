use("wheels_alpes");
const desde = new Date("2026-01-01T00:00:00Z");
const hasta = new Date("2026-12-01T00:00:00Z");
const estadosVisibles = ["publicada", "destacada"];
const conductoresZona = null;
const conductorElegido = "1000001";
const anio = 2026;
const conductoresUniversidad = ["1000001", "1000002", "1000003", "1000004", "1000005",
                                "1000006", "1000007", "1000008"];
const pasajeroElegido = "1000101";
const filtroRFC1 = {
  estado: { $in: estadosVisibles },
  fecha_creacion: { $gte: desde, $lt: hasta }
};
if (conductoresZona !== null) {
  filtroRFC1.documento_conductor = { $in: conductoresZona };
}

print("---- RFC1 ----");
printjson(db.resenas.aggregate([
  { $match: filtroRFC1 },
  { $group: {
      _id: "$documento_conductor",
      calificacion_promedio: { $avg: "$calificacion" },
      total_resenas: { $sum: 1 },
      viajes: { $addToSet: "$id_viaje" }
  } },
  { $project: {
      _id: 0,
      documento_conductor: "$_id",
      calificacion_promedio: { $round: ["$calificacion_promedio", 2] },
      total_resenas: 1,
      viajes_con_resena: { $size: "$viajes" }
  } },
  { $sort: { calificacion_promedio: -1, total_resenas: -1 } },
  { $limit: 10 }
]).toArray());
print("---- RFC2 ----");
printjson(db.resenas.aggregate([
  { $match: {
      documento_conductor: conductorElegido,
      estado: { $in: estadosVisibles },
      fecha_creacion: {
        $gte: new Date(anio + "-01-01T00:00:00Z"),
        $lt: new Date((anio + 1) + "-01-01T00:00:00Z")
      }
  } },
  { $group: {
      _id: { anio: { $year: "$fecha_creacion" }, mes: { $month: "$fecha_creacion" } },
      promedio: { $avg: "$calificacion" },
      total_resenas: { $sum: 1 }
  } },
  { $sort: { "_id.anio": 1, "_id.mes": 1 } },
  { $project: {
      _id: 0,
      anio: "$_id.anio",
      mes: "$_id.mes",
      promedio: { $round: ["$promedio", 2] },
      total_resenas: 1
  } }
]).toArray());
const filtroRFC3 = {
  documento_conductor: { $in: conductoresUniversidad },
  estado: { $in: estadosVisibles }
};

print("---- RFC3 ----");
printjson(db.resenas.aggregate([
  { $match: filtroRFC3 },
  { $group: {
      _id: "$documento_conductor",
      calificacion_promedio: { $avg: "$calificacion" },
      total_resenas: { $sum: 1 },
      resenas_con_respuesta: {
        $sum: { $cond: [{ $eq: [{ $type: "$respuesta" }, "object"] }, 1, 0] }
      }
  } },
  { $lookup: {
      from: "resenas",
      pipeline: [
        { $match: filtroRFC3 },
        { $group: { _id: null, promedio: { $avg: "$calificacion" } } }
      ],
      as: "universidad"
  } },
  { $addFields: { promedio_universidad: { $first: "$universidad.promedio" } } },
  { $project: {
      _id: 0,
      documento_conductor: "$_id",
      calificacion_promedio: { $round: ["$calificacion_promedio", 2] },
      total_resenas: 1,
      porcentaje_respuesta: {
        $round: [{ $multiply: [{ $divide: ["$resenas_con_respuesta", "$total_resenas"] }, 100] }, 1]
      },
      promedio_universidad: { $round: ["$promedio_universidad", 2] },
      bajo_el_promedio: { $lt: ["$calificacion_promedio", "$promedio_universidad"] }
  } },
  { $sort: { calificacion_promedio: 1 } }
]).toArray());
print("---- RFA1 (a) resumen ----");
printjson(db.resenas.aggregate([
  { $match: {
      documento_conductor: conductorElegido,
      fecha_creacion: { $gte: desde, $lt: hasta }
  } },
  { $group: {
      _id: null,
      total_resenas: { $sum: { $cond: [{ $ne: ["$estado", "eliminada"] }, 1, 0] } },
      calificacion_promedio: {
        $avg: { $cond: [{ $ne: ["$estado", "eliminada"] }, "$calificacion", "$$REMOVE"] }
      },
      resenas_respondidas: {
        $sum: { $cond: [
          { $and: [{ $ne: ["$estado", "eliminada"] }, { $eq: [{ $type: "$respuesta" }, "object"] }] },
          1, 0
        ] }
      },
      resenas_eliminadas: { $sum: { $cond: [{ $eq: ["$estado", "eliminada"] }, 1, 0] } }
  } },
  { $project: {
      _id: 0,
      total_resenas: 1,
      calificacion_promedio: { $round: ["$calificacion_promedio", 2] },
      porcentaje_respondidas: {
        $cond: [
          { $eq: ["$total_resenas", 0] },
          0,
          { $round: [{ $multiply: [{ $divide: ["$resenas_respondidas", "$total_resenas"] }, 100] }, 1] }
        ]
      },
      resenas_eliminadas: 1
  } }
]).toArray());

print("---- RFA1 (b) evolucion ----");
printjson(db.resenas.aggregate([
  { $match: {
      documento_conductor: conductorElegido,
      estado: { $ne: "eliminada" },
      fecha_creacion: { $gte: desde, $lt: hasta }
  } },
  { $group: {
      _id: { anio: { $year: "$fecha_creacion" }, mes: { $month: "$fecha_creacion" } },
      promedio: { $avg: "$calificacion" },
      total_resenas: { $sum: 1 }
  } },
  { $sort: { "_id.anio": 1, "_id.mes": 1 } },
  { $project: {
      _id: 0,
      anio: "$_id.anio",
      mes: "$_id.mes",
      promedio: { $round: ["$promedio", 2] },
      total_resenas: 1
  } }
]).toArray());

print("---- RFA1 (c) listado de resenas ----");
printjson(db.resenas.aggregate([
  { $match: {
      documento_conductor: conductorElegido,
      fecha_creacion: { $gte: desde, $lt: hasta }
  } },
  { $project: {
      _id: 0,
      id_viaje: 1,
      calificacion: 1,
      estado: 1,
      tiene_respuesta: { $eq: [{ $type: "$respuesta" }, "object"] },
      fecha_creacion: 1
  } },
  { $sort: { fecha_creacion: -1 } }
]).toArray());
print("---- RFA2 (a) reseñas escritas ----");
printjson(db.resenas.aggregate([
  { $match: {
      documento_pasajero: pasajeroElegido,
      estado: { $ne: "eliminada" },
      fecha_creacion: { $gte: desde, $lt: hasta }
  } },
  { $group: {
      _id: null,
      total_resenas_escritas: { $sum: 1 },
      promedio_otorgado: { $avg: "$calificacion" },
      resenas_con_respuesta: {
        $sum: { $cond: [{ $eq: [{ $type: "$respuesta" }, "object"] }, 1, 0] }
      }
  } },
  { $project: {
      _id: 0,
      total_resenas_escritas: 1,
      promedio_otorgado: { $round: ["$promedio_otorgado", 2] },
      resenas_con_respuesta: 1
  } }
]).toArray());

print("---- RFA2 (b) calificaciones recibidas ----");
printjson(db.calificaciones.aggregate([
  { $match: {
      documento_pasajero: pasajeroElegido,
      fecha: { $gte: desde, $lt: hasta }
  } },
  { $group: {
      _id: null,
      total_calificaciones_recibidas: { $sum: 1 },
      promedio_recibido: { $avg: "$puntuacion" }
  } },
  { $project: {
      _id: 0,
      total_calificaciones_recibidas: 1,
      promedio_recibido: { $round: ["$promedio_recibido", 2] }
  } }
]).toArray());
