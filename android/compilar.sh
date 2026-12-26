#!/usr/bin/env bash
# Genera android/salida/turbo-pascal.apk con la web de docs/ dentro.
#
# Requisitos en Ubuntu o Debian (no hace falta Android Studio):
#   sudo apt install aapt apksigner zipalign dalvik-exchange \
#                    android-sdk-platform-23 default-jdk-headless
#
# Firma: Android solo actualiza una app si el APK nuevo lleva la misma firma.
# La clave se lee de android/firma.jks y, si no existe, se crea. Está en
# .gitignore: hay que guardarla aparte y no publicarla.
#   CLAVE_FIRMA  contraseña de la clave (por defecto, "turbopascal")
set -euo pipefail
cd "$(dirname "$0")"

PLATAFORMA=${PLATAFORMA:-/usr/lib/android-sdk/platforms/android-23/android.jar}
export CLAVE_FIRMA=${CLAVE_FIRMA:-turbopascal}
FIRMA=firma.jks
SALIDA=salida
APK=$SALIDA/turbo-pascal.apk

rm -rf "$SALIDA"
mkdir -p "$SALIDA/clases" "$SALIDA/assets"
cp -r ../docs "$SALIDA/assets/web"

echo "1/4 Compilando Java"
# dalvik-exchange solo admite bytecode de Java 8 o anterior.
javac -nowarn -Xlint:-options -source 8 -target 8 -encoding UTF-8 \
      -bootclasspath "$PLATAFORMA" -d "$SALIDA/clases" \
      $(find src -name '*.java')
dalvik-exchange --dex --min-sdk-version=24 \
      --output="$SALIDA/classes.dex" "$SALIDA/clases"

echo "2/4 Empaquetando"
aapt package -f -M AndroidManifest.xml -S res -A "$SALIDA/assets" \
     -I "$PLATAFORMA" -F "$SALIDA/sin-firmar.apk"
(cd "$SALIDA" && aapt add sin-firmar.apk classes.dex >/dev/null)
zipalign -f 4 "$SALIDA/sin-firmar.apk" "$SALIDA/alineado.apk"

echo "3/4 Firmando"
if [ ! -f "$FIRMA" ]; then
  keytool -genkeypair -keystore "$FIRMA" -alias app -storepass:env CLAVE_FIRMA \
          -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Turbo Pascal"
fi
apksigner sign --ks "$FIRMA" --ks-pass env:CLAVE_FIRMA --out "$APK" "$SALIDA/alineado.apk"

echo "4/4 Comprobando la firma"
apksigner verify "$APK"
rm -rf "$SALIDA/clases" "$SALIDA/assets" "$SALIDA"/*.dex "$SALIDA/sin-firmar.apk" "$SALIDA/alineado.apk"
ls -l "$APK"
