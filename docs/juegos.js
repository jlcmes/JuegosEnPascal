/*
 * Catálogo de la web. Para añadir un programa:
 *   1. Añadirlo a JUEGOS en herramientas/empaquetar.py y ejecutar el script.
 *   2. Añadir aquí su ficha. "id" es el nombre del .jsdos, sin extensión.
 */
const JUEGOS = [
  {
    id: "tankedl2",
    titulo: "Rompe-Tanketes",
    descripcion: "Hundir la flota con tanques, de 2 a 4 jugadores por turnos.",
    controles: "Cualquier tecla salta la presentación. Elige jugadores y pulsa Intro. Aviso: la pantalla parpadea con fuerza hasta que pulses otra tecla. Dispara con dos cifras: columna y fila. Esc sale.",
  },
  {
    id: "tribial2",
    titulo: "Tribial (ratón)",
    descripcion: "Preguntas y respuestas para 2 jugadores. Gana quien consiga los 5 quesitos.",
    controles: "Haz clic en la respuesta o pulsa 1, 2 o 3. Esc o el botón SALIR terminan.",
  },
  {
    id: "tribial",
    titulo: "Tribial (teclado)",
    descripcion: "La primera versión del Tribial, sin ratón.",
    controles: "Responde con 1, 2 o 3. Esc sale durante las preguntas.",
  },
  {
    id: "crucex4",
    titulo: "Choka-Koches",
    descripcion: "Animación de un cruce con semáforos y dos coches.",
    controles: "Pulsa Intro para empezar. Lo demás es automático.",
  },
];
