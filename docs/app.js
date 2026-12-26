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

  // Códigos con los que js-dos identifica cada tecla (los de GLFW).
  const CODIGOS_TECLA = { Intro: 257, Esc: 256 };
  for (const cifra of "0123456789") CODIGOS_TECLA[cifra] = cifra.charCodeAt(0);

  function pintarLista() {
    for (const juego of JUEGOS) {
      const enlace = document.createElement("a");
      enlace.href = "?juego=" + encodeURIComponent(juego.id);
      enlace.textContent = juego.titulo;
      if (juego.id === elegido) enlace.setAttribute("aria-current", "page");
      porId("lista").append(enlace);
    }
  }

  // Botones para jugar sin teclado. estilo.css solo los muestra si la pantalla
  // es táctil. "emulador" es el objeto que devuelve js-dos al arrancar.
  function pintarTeclado(teclas, emulador) {
    for (const tecla of teclas) {
      const boton = document.createElement("button");
      const enviar = (pulsada) => emulador.sendKeyEvent(CODIGOS_TECLA[tecla], pulsada);
      boton.type = "button";
      boton.textContent = tecla;
      boton.addEventListener("pointerdown", () => enviar(true));
      for (const fin of ["pointerup", "pointercancel", "pointerleave"]) {
        boton.addEventListener(fin, () => enviar(false));
      }
      porId("teclado").append(boton);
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
      const emulador = await Dos(porId("pantalla"), {
        style: "none", // solo la pantalla, sin la interfaz de js-dos
      }).run("juegos/" + juego.id + ".jsdos");
      pintarTeclado(juego.teclas, emulador);
      // js-dos solo lee el teclado mientras la pantalla tiene el foco.
      porId("pantalla").focus({ preventScroll: true });
    } catch (error) {
      console.error(error);
      porId("aviso").textContent =
        "No se ha podido arrancar el juego. Recarga la página para reintentarlo.";
      porId("aviso").hidden = false;
    }
  }

  // El iPhone y la app de Android no permiten la pantalla completa.
  porId("completa").hidden = !document.fullscreenEnabled;
  porId("completa").addEventListener("click", () => {
    porId("pantalla").requestFullscreen();
    porId("pantalla").focus();
  });

  pintarLista();
  const juego = JUEGOS.find((j) => j.id === elegido);
  if (juego) arrancar(juego);
})();
