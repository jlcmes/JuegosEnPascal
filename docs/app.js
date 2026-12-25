/*
 * Muestra la lista de juegos y arranca el elegido en js-dos.
 *
 * El juego va en la dirección (?juego=tankedl2). Así cada uno tiene su enlace,
 * y al cambiar de juego se recarga la página, que detiene el emulador anterior.
 */
(function () {
  "use strict";

  const porId = (id) => document.getElementById(id);
  const elegido = new URLSearchParams(location.search).get("juego");

  function pintarLista() {
    for (const juego of JUEGOS) {
      const enlace = document.createElement("a");
      enlace.href = "?juego=" + encodeURIComponent(juego.id);
      enlace.textContent = juego.titulo;
      if (juego.id === elegido) enlace.setAttribute("aria-current", "page");
      porId("lista").append(enlace);
    }
  }

  async function arrancar(juego) {
    document.title = juego.titulo + " - Proyectos en Turbo Pascal";
    porId("titulo").textContent = juego.titulo;
    porId("descripcion").textContent = juego.descripcion;
    porId("controles").textContent = juego.controles;
    porId("ficha").hidden = false;
    porId("pantalla").hidden = false;
    porId("aviso").hidden = true;

    // Carpeta desde la que js-dos carga el emulador (wdosbox.js y .wasm).
    emulators.pathPrefix = "js-dos/";

    try {
      await Dos(porId("pantalla"), {
        style: "none", // solo la pantalla, sin la interfaz de js-dos
      }).run("juegos/" + juego.id + ".jsdos");
      // js-dos solo lee el teclado mientras la pantalla tiene el foco.
      porId("pantalla").focus({ preventScroll: true });
    } catch (error) {
      console.error(error);
      porId("aviso").textContent =
        "No se ha podido arrancar el juego. Recarga la página para reintentarlo.";
      porId("aviso").hidden = false;
    }
  }

  porId("completa").addEventListener("click", () => {
    porId("pantalla").requestFullscreen();
    porId("pantalla").focus();
  });

  pintarLista();
  const juego = JUEGOS.find((j) => j.id === elegido);
  if (juego) arrancar(juego);
})();
