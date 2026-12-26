# Proyectos en Turbo Pascal

Programas escritos en Turbo Pascal 7.0 durante el bachillerato (1998-2000) en
el Instituto Universidad Laboral, recuperados para poder compilarlos y jugar
en el navegador.

| Programa | Qué es |
| --- | --- |
| `TANKEDL2` | Rompe-Tanketes: hundir la flota con tanques, de 2 a 4 jugadores |
| `TRIBIAL` | Preguntas y respuestas para 2 jugadores, con teclado |
| `TRIBIAL2` | La misma idea, con ratón |
| `CRUCEX4` | Choka-Koches: animación de un cruce con semáforos |
| `src/ejercicios` | Ejercicios de clase: áreas, volúmenes, ecuaciones, molalidad |

## Estructura

```
src/juegos/      Fuentes de los juegos
src/ejercicios/  Fuentes de los ejercicios
src/milib/       Unidades LIB, RATON y PRESENT, que usan los juegos
datos/           Preguntas del Tribial en texto
bin/             Juegos compilados y preguntas en .DAT
bin/soporte/     Controlador gráfico y fuentes de Borland que necesitan
herramientas/    GENDAT.EXE (.TXT a .DAT) y empaquetar.py (bin/ a web)
docs/            Web que publica GitHub Pages
android/         App de Android con la misma web dentro
```

## Publicar en GitHub

1. Crea en GitHub un repositorio **vacío** (sin README ni licencia). Con una
   cuenta gratuita, GitHub Pages exige que sea público.
2. Desde esta carpeta:

   ```
   git remote add origin https://github.com/USUARIO/REPOSITORIO.git
   git push -u origin main
   ```

   Hay que subirlo con `git push`. Si se arrastran los ficheros a la web de
   GitHub, no se convierten las tildes de los `.PAS`.
3. En el repositorio: **Settings > Pages > Deploy from a branch**, rama `main`,
   carpeta `/docs`.

En un par de minutos la web queda en `https://USUARIO.github.io/REPOSITORIO/`.

Para probarla antes en local (abrir `index.html` directamente no funciona):

```
python3 -m http.server --directory docs
```

y abrir <http://localhost:8000>.

## App de Android

`android/compilar.sh` mete la web de `docs/` en un APK que funciona sin conexión
(Android 7 o posterior). Los requisitos y la firma se explican al principio del
script. Para publicar una versión nueva, sube `versionCode` en
`AndroidManifest.xml` y firma con la misma clave.

## Modificar un juego

1. Copia a la carpeta de Turbo Pascal los `.PAS` de `src/juegos` y `src/milib`.
   Turbo Pascal no se incluye aquí por ser software comercial.
2. Abre el programa en DOSBox con `TURBO JUEGO.PAS` y pulsa F9.
3. Copia el `.EXE` a `bin/`.
4. Ejecuta `python3 herramientas/empaquetar.py`, sube los cambios y, si usas la
   app, vuelve a ejecutar `android/compilar.sh`.

Para cambiar preguntas, edita el `.TXT` de `datos/`, ejecuta `GENDAT` en DOSBox
en esa carpeta, copia el `.DAT` a `bin/` y repite el paso 4. Cada pregunta
ocupa cinco líneas: enunciado, tres respuestas y número de la correcta.

## Codificación de los ficheros

Los `.PAS` y `.TXT` usan la codificación de DOS (CP850). Git los guarda en
UTF-8, para que se lean bien en GitHub, y los convierte a CP850 al clonar. Lo
define `.gitattributes`. El editor debe abrirlos como CP850.

## Cambios respecto a los originales

El primer commit contiene los programas tal como eran. Las correcciones llevan
la palabra `CORREGIDO` y conservan comentada la línea original.

| Programa | Fallo corregido |
| --- | --- |
| `TANKEDL2` | Nunca había tanques en la fila ni en la columna 9 |
| `TRIBIAL`, `TRIBIAL2` | Nunca salía la última pregunta de cada categoría |
| `TRIBIAL`, `TRIBIAL2` | La partida se cortaba sin ganador con 4 quesitos contra 1 |
| `TRIBIAL2` | La presentación no avanzaba con el teclado, solo con el ratón |
| `RAIZ2` | Mostraba `-b/a` en lugar de su raíz cuadrada |
| `RAIZ3`, `RAIZ4` | Rechazaban ecuaciones cuya solución es una raíz doble |
| `RAIZ4` | Faltaban paréntesis en la fórmula de segundo grado |

La librería original del profesor se perdió. `LIB` y `RATON` se han recreado a
partir de cómo las usan los juegos. De `PRESENT` solo se conocía el nombre de
su procedimiento, así que su dibujo es nuevo.

## Componentes de terceros

- `docs/js-dos`: [js-dos](https://js-dos.com) 7.5.0, sin modificar. GPL-2.0.
- `bin/soporte`: controlador BGI y fuentes de Turbo Pascal, de Borland.
