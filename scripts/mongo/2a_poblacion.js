use("wheels_alpes");
const conductores = [];
const pasajeros = [];
for (let i = 1; i <= 10; i++) {
  conductores.push(String(1000000 + i));
}
for (let i = 1; i <= 30; i++) {
  pasajeros.push(String(1000100 + i));
}
const nombres = ["Juliana", "Camilo", "Valentina", "Andres", "Laura",
                 "Santiago", "Daniela", "Mateo", "Sara", "Nicolas"];
const apellidos = ["Perez Vargas", "Gomez Rios", "Diaz Sanchez", "Torres Lopez", "Ramirez Cruz"];
const calidad = [5, 4, 4, 3, 5, 2, 4, 3, 4, 3];
const comentariosResena = {
  1: "Muy mala experiencia",
  2: "El viaje fue incomodo",
  3: "Normal, nada especial",
  4: "Buen viaje, puntual",
  5: "Muy puntual y amable"
};
const respuestas = ["Gracias por viajar conmigo!", "Gracias por tu comentario", "Con gusto, nos vemos pronto"];
let semilla = 12345;
function azar() {
  semilla = (semilla * 16807) % 2147483647;
  return semilla / 2147483647;
}
function limitar(x, min, max) {
  if (x < min) {
    return min;
  }
  if (x > max) {
    return max;
  }
  return x;
}
const listaResenas = [];
const listaCalificaciones = [];
for (let idViaje = 1; idViaje <= 150; idViaje++) {
  const idxConductor = idViaje % 10;
  const conductor = conductores[idxConductor];
  const mes = 1 + Math.floor(azar() * 11);
  const dia = 1 + Math.floor(azar() * 28);
  const hora = 6 + Math.floor(azar() * 14);
  const fechaViaje = new Date(Date.UTC(2026, mes - 1, dia, hora, 0, 0));
  const nPasajeros = 1 + Math.floor(azar() * 3);
  const inicio = Math.floor(azar() * pasajeros.length);
  for (let k = 0; k < nPasajeros; k++) {
    const idxPasajero = (inicio + k) % pasajeros.length;
    const pasajero = pasajeros[idxPasajero];
    const nombre = nombres[idxPasajero % nombres.length] + " " + apellidos[idxPasajero % apellidos.length];
    if (azar() < 0.9) {
      const cal = limitar(Math.round(calidad[idxConductor] + (azar() - 0.5) * 2.5), 1, 5);
      const fechaResena = new Date(fechaViaje.getTime() + 3600000 * 2);
      const r = azar();
      let estado = "publicada";
      if (r < 0.06) {
        estado = "eliminada";
      } else if (r < 0.16 && cal >= 4) {
        estado = "destacada";
      }
      const resena = {
        id_viaje: NumberInt(idViaje),
        documento_conductor: conductor,
        documento_pasajero: pasajero,
        nombre_pasajero: nombre,
        calificacion: NumberInt(cal),
        comentario: comentariosResena[cal],
        fecha_creacion: fechaResena,
        estado: estado,
        votos_utiles: NumberInt(Math.floor(azar() * 15))
      };
      if (estado === "eliminada") {
        resena.fecha_eliminacion = new Date(fechaResena.getTime() + 2 * 86400000);
      } else if (azar() < 0.4) {
        resena.respuesta = {
          texto: respuestas[Math.floor(azar() * respuestas.length)],
          fecha: new Date(fechaResena.getTime() + 86400000)
        };
      }
      listaResenas.push(resena);
    }
    if (azar() < 0.8) {
      const punt = limitar(Math.round(4 + (azar() - 0.5) * 3), 1, 5);
      const calificacion = {
        id_viaje: NumberInt(idViaje),
        documento_conductor: conductor,
        documento_pasajero: pasajero,
        puntuacion: NumberInt(punt),
        fecha: new Date(fechaViaje.getTime() + 3600000 * 3)
      };
      if (azar() < 0.5) {
        calificacion.comentario = "Muy buena compania";
      }
      listaCalificaciones.push(calificacion);
    }
  }
}
db.resenas.insertMany(listaResenas);
db.calificaciones.insertMany(listaCalificaciones);
print("Resenas insertadas: " + db.resenas.countDocuments());
print("Calificaciones insertadas: " + db.calificaciones.countDocuments());