#!/usr/bin/env python3
"""Genera los paquetes .jsdos que carga la web (docs/juegos/).

Un .jsdos es un ZIP con los ficheros del disco C: y la configuración de DOSBox
en .jsdos/dosbox.conf. Ejecutar este programa cada vez que cambie algo en bin/:

    python3 herramientas/empaquetar.py

Solo necesita Python 3.9 o posterior, sin dependencias.
"""

import zipfile
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
BIN = RAIZ / "bin"
SALIDA = RAIZ / "docs" / "juegos"

BGI = ["soporte/EGAVGA.BGI"]
LETRAS = ["soporte/SANS.CHR", "soporte/LITT.CHR", "soporte/TRIP.CHR"]
PREGUNTAS = ["DEPOR.DAT", "ESPEC.DAT", "GEOGRAF.DAT", "LITER.DAT", "NATUR.DAT"]

# Programa (sin extensión) -> ficheros de bin/ que necesita, además del .EXE.
JUEGOS = {
    "TANKEDL2": BGI,
    "TRIBIAL": BGI + LETRAS + PREGUNTAS,
    "TRIBIAL2": BGI + LETRAS + PREGUNTAS,
    "CRUCEX4": BGI,
}

# Velocidad fija: con "auto" los programas irían distinto en cada ordenador.
# Al terminar, el juego vuelve a empezar tras pulsar una tecla.
DOSBOX_CONF = """\
[cpu]
core=auto
cputype=auto
cycles=fixed 30000

[autoexec]
@echo off
mount c .
c:
:inicio
cls
{programa}.EXE
echo.
echo Pulsa una tecla para volver a empezar.
pause > nul
goto inicio
"""

# Fecha fija para que el paquete solo cambie en git si cambia su contenido.
FECHA_ZIP = (2000, 1, 1, 0, 0, 0)


def empaquetar(programa: str, extras: list[str]) -> Path:
    """Crea el .jsdos de un programa y devuelve su ruta."""
    contenido = {".jsdos/dosbox.conf": DOSBOX_CONF.format(programa=programa).encode()}
    for nombre in [f"{programa}.EXE", *extras]:
        ruta = BIN / nombre
        # Los juegos buscan todo en el directorio actual: se quitan subcarpetas.
        contenido[ruta.name] = ruta.read_bytes()

    destino = SALIDA / f"{programa.lower()}.jsdos"
    with zipfile.ZipFile(destino, "w") as paquete:
        for nombre, datos in contenido.items():
            info = zipfile.ZipInfo(nombre, FECHA_ZIP)
            info.compress_type = zipfile.ZIP_DEFLATED
            paquete.writestr(info, datos)
    return destino


def main() -> None:
    SALIDA.mkdir(parents=True, exist_ok=True)
    for programa, extras in JUEGOS.items():
        destino = empaquetar(programa, extras)
        print(f"{destino.relative_to(RAIZ)}  {destino.stat().st_size} bytes")


if __name__ == "__main__":
    main()
