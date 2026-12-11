package com.sohbet.sohbet_uygulamasi

import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Biyometrik kilit (local_auth) desteği için FlutterFragmentActivity kullanılır.
 * Ek olarak "Bir Kez Görüntüle" ve kilit ekranında ekran görüntüsü engellemek için
 * FLAG_SECURE kanalı sağlanır.
 */
class MainActivity : FlutterFragmentActivity() {
    companion object {
        private const val EKRAN_GUVENLIGI_KANALI = "com.sohbet.sohbet_uygulamasi/ekran_guvenligi"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            EKRAN_GUVENLIGI_KANALI,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "guvenliModAc" -> {
                    window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    result.success(true)
                }
                "guvenliModKapat" -> {
                    window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }
}
