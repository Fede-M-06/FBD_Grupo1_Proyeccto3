use("wheels_alpes");
function probar(nombre, accion) {
  try {
    accion();
    print("FALLO  - " + nombre + ": MongoDB lo ACEPTO (no deberia)");
  } catch (e) {
    print("OK     - " + nombre + ": rechazado (" + e.codeName + ", codigo " + e.code + ")");
  }
}
function resenaValida() {
  return {
    id_viaje: NumberInt(9001),
    documento_conductor: "1000001",
    documento_pasajero: "1000101",
    nombre_pasajero: "Juliana Perez Vargas",
    calificacion: NumberInt(5),
    comentario: "Muy puntual y amable",
    fecha_creacion: new Date(),
    estado: "publicada",
    votos_utiles: NumberInt(0)
  };
}
print("===== RF1: reseñas invalidas =====");
probar("calificacion = 6 (fuera de 1 a 5)", function () {
  const d = resenaValida(); d.calificacion = NumberInt(6);
  db.resenas.insertOne(d);
});
probar("calificacion = 0", function () {
  const d = resenaValida(); d.calificacion = NumberInt(0);
  db.resenas.insertOne(d);
});
probar("calificacion decimal (4.5), debe ser entero", function () {
  const d = resenaValida(); d.calificacion = 4.5;
  db.resenas.insertOne(d);
});
probar("comentario vacio", function () {
  const d = resenaValida(); d.comentario = "";
  db.resenas.insertOne(d);
});
probar("falta el campo requerido nombre_pasajero", function () {
  const d = resenaValida(); delete d.nombre_pasajero;
  db.resenas.insertOne(d);
});
probar("estado no permitido ('borrada')", function () {
  const d = resenaValida(); d.estado = "borrada";
  db.resenas.insertOne(d);
});
probar("documento_pasajero muy corto (3 caracteres)", function () {
  const d = resenaValida(); d.documento_pasajero = "123";
  db.resenas.insertOne(d);
});
probar("id_viaje como texto en vez de numero", function () {
  const d = resenaValida(); d.id_viaje = "25";
  db.resenas.insertOne(d);
});
probar("fecha_creacion como texto en vez de fecha", function () {
  const d = resenaValida(); d.fecha_creacion = "2026-10-23";
  db.resenas.insertOne(d);
});
probar("respuesta sin el campo texto", function () {
  const d = resenaValida(); d.respuesta = { fecha: new Date() };
  db.resenas.insertOne(d);
});
print("===== RF1: duplicado (indice unico) =====");
db.resenas.insertOne(resenaValida());   
print("OK     - reseña valida insertada (control)");
probar("misma reseña (mismo viaje y pasajero) por segunda vez", function () {
  db.resenas.insertOne(resenaValida());
});

print("===== RF2: editar reseña con valores invalidos =====");

probar("editar calificacion a 0", function () {
  db.resenas.updateOne(
    { id_viaje: NumberInt(9001), documento_pasajero: "1000101" },
    { $set: { calificacion: NumberInt(0) } }
  );
});

probar("editar calificacion a 10", function () {
  db.resenas.updateOne(
    { id_viaje: NumberInt(9001), documento_pasajero: "1000101" },
    { $set: { calificacion: NumberInt(10) } }
  );
});

probar("editar comentario a vacio", function () {
  db.resenas.updateOne(
    { id_viaje: NumberInt(9001), documento_pasajero: "1000101" },
    { $set: { comentario: "" } }
  );
});

probar("editar estado a un valor no permitido", function () {
  db.resenas.updateOne(
    { id_viaje: NumberInt(9001), documento_pasajero: "1000101" },
    { $set: { estado: "oculta" } }
  );
});

print("===== RF2: edicion VALIDA =====");
db.resenas.updateOne(
  { id_viaje: NumberInt(9001), documento_pasajero: "1000101" },
  { $set: { calificacion: NumberInt(4), comentario: "Buen viaje, lo edite" } }
);
printjson(db.resenas.findOne({ id_viaje: NumberInt(9001) }));
db.resenas.deleteOne({ id_viaje: NumberInt(9001) });
print("Documento de prueba eliminado.");