
//TODO ESTO FUE HECHO CON AYUDA DE IAG: dio la logica y comandos claves, y ayudo a escribir algunas partes del codigo. 
// Sin embargo, todo fue revisado y todas las decisiones hechas por la IAG se validaron con todos los miembros del grupo
  
use("wheels_alpes");
// 1. Validacion de RESENAS (pasajero -> conductor)

db.runCommand({
  collMod: "resenas",
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["id_viaje", "documento_conductor", "documento_pasajero",
                 "nombre_pasajero", "calificacion", "comentario",
                 "fecha_creacion", "estado"],
      properties: {
        id_viaje:            { bsonType: "int", minimum: 1 },
        documento_conductor: { bsonType: "string", minLength: 6, maxLength: 10 },
        documento_pasajero:  { bsonType: "string", minLength: 6, maxLength: 10 },
        nombre_pasajero:     { bsonType: "string", minLength: 1 },
        calificacion:        { bsonType: "int", minimum: 1, maximum: 5 },      // RF1: 1 a 5 estrellas
        comentario:          { bsonType: "string", minLength: 1 },             // RF1: no puede estar vacio
        fecha_creacion:      { bsonType: "date" },
        estado:              { enum: ["publicada", "destacada", "eliminada"] }, // RF5 / RF9
        votos_utiles:        { bsonType: "int", minimum: 0 },                  // RF4: orden por utilidad
        fecha_eliminacion:   { bsonType: "date" },                             // RF8: marca de tiempo
        respuesta: {                                                           // RF7: embebida y opcional
          bsonType: "object",
          required: ["texto", "fecha"],
          properties: {
            texto: { bsonType: "string", minLength: 1 },
            fecha: { bsonType: "date" }
          }
        }
      }
    }
  },
  validationLevel: "strict",   // revisa todos los inserts y updates
  validationAction: "error"    // si no cumple, lo rechaza
});

// 2. Validacion de CALIFICACIONES (conductor -> pasajero)

db.runCommand({
  collMod: "calificaciones",
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["id_viaje", "documento_conductor", "documento_pasajero",
                 "puntuacion", "fecha"],
      properties: {
        id_viaje:            { bsonType: "int", minimum: 1 },
        documento_conductor: { bsonType: "string", minLength: 6, maxLength: 10 },
        documento_pasajero:  { bsonType: "string", minLength: 6, maxLength: 10 },
        puntuacion:          { bsonType: "int", minimum: 1, maximum: 5 },      // RF6: 1 a 5 estrellas
        comentario:          { bsonType: "string", minLength: 1, maxLength: 280 }, // RF6: opcional y breve
        fecha:               { bsonType: "date" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// 3. Valores unicos (no se pueden repetir)
// RF1: un pasajero no puede resenar dos veces el mismo viaje
db.resenas.createIndex(
  { id_viaje: 1, documento_pasajero: 1 },
  { unique: true }
);

// RF6: un conductor no puede calificar dos veces al mismo pasajero en el mismo viaje
db.calificaciones.createIndex(
  { id_viaje: 1, documento_pasajero: 1 },
  { unique: true }
);

// 4. Verificar que las reglas quedaron guardadas
db.getCollectionInfos({ name: "resenas" })[0].options.validator;
db.getCollectionInfos({ name: "calificaciones" })[0].options.validator;
db.resenas.getIndexes();
db.calificaciones.getIndexes();
