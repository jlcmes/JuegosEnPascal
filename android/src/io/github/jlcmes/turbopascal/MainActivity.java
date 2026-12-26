package io.github.jlcmes.turbopascal;

import android.app.Activity;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.view.WindowManager;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/**
 * Muestra la web de docs/, incluida dentro del APK, en un WebView.
 *
 * El navegador no permite cargar WebAssembly ni workers desde file://. Por eso
 * la web se sirve en una dirección https ficticia: las peticiones se
 * interceptan aquí y se responden con los ficheros de assets/web.
 */
public class MainActivity extends Activity {

    /** Dominio que Android reserva para contenido local de las apps. */
    private static final String DOMINIO = "appassets.androidplatform.net";
    private static final String INICIO = "https://" + DOMINIO + "/index.html";
    private static final String CARPETA_WEB = "web";

    /** Tipos MIME por extensión. WebAssembly exige el suyo para compilarse. */
    private static final Map<String, String> TIPOS = new HashMap<>();
    static {
        TIPOS.put("html", "text/html");
        TIPOS.put("css", "text/css");
        TIPOS.put("js", "text/javascript");
        TIPOS.put("png", "image/png");
        TIPOS.put("wasm", "application/wasm");
    }

    private WebView web;

    @Override
    protected void onCreate(Bundle estado) {
        super.onCreate(estado);
        // En Rompe-Tanketes se puede pensar un rato sin tocar la pantalla.
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);

        web = new WebView(this);
        web.setBackgroundColor(Color.rgb(0, 0, 0xA8));
        web.setWebViewClient(new ClienteLocal());

        WebSettings ajustes = web.getSettings();
        ajustes.setJavaScriptEnabled(true);
        ajustes.setDomStorageEnabled(true); // js-dos guarda ahí sus ajustes
        ajustes.setMediaPlaybackRequiresUserGesture(false);
        ajustes.setAllowFileAccess(false);
        ajustes.setAllowContentAccess(false);

        setContentView(web);
        web.loadUrl(INICIO);
    }

    @Override
    protected void onPause() {
        web.onPause(); // detiene el juego y su sonido en segundo plano
        super.onPause();
    }

    @Override
    protected void onResume() {
        super.onResume();
        web.onResume();
    }

    @Override
    protected void onDestroy() {
        web.destroy();
        super.onDestroy();
    }

    /** Atrás vuelve al juego anterior y, si no lo hay, cierra la app. */
    @Override
    public void onBackPressed() {
        if (web.canGoBack()) {
            web.goBack();
        } else {
            super.onBackPressed();
        }
    }

    /** Responde a todas las peticiones con los ficheros del APK. */
    private class ClienteLocal extends WebViewClient {

        @Override
        public WebResourceResponse shouldInterceptRequest(
                WebView vista, WebResourceRequest peticion) {
            Uri url = peticion.getUrl();
            // blob: y data: son contenido generado por la propia página.
            if (!"https".equals(url.getScheme()) && !"http".equals(url.getScheme())) {
                return null;
            }
            if (!DOMINIO.equals(url.getHost())) {
                return noEncontrado();
            }
            try {
                return new WebResourceResponse(tipoMime(url.getPath()), "UTF-8",
                        getAssets().open(CARPETA_WEB + url.getPath()));
            } catch (IOException error) {
                return noEncontrado();
            }
        }

        private String tipoMime(String ruta) {
            String extension = ruta.substring(ruta.lastIndexOf('.') + 1);
            String tipo = TIPOS.get(extension);
            return tipo != null ? tipo : "application/octet-stream";
        }

        private WebResourceResponse noEncontrado() {
            return new WebResourceResponse("text/plain", "UTF-8", 404, "Not Found",
                    new HashMap<String, String>(), new ByteArrayInputStream(new byte[0]));
        }
    }
}
