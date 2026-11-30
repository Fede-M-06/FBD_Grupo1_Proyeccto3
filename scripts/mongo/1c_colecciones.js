
use("wheels_alpes");
// 2. Coleccion de resenas (pasajero -> conductor)
db.createCollection("resenas");
// 3. Coleccion de calificaciones (conductor -> pasajero)
db.createCollection("calificaciones");
// 4. Verificar que se crearon
db.getCollectionNames();
