package com.roidnet.ielts

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        flutterEngine.plugins.add(GoogleMobileAdsPlugin())
        super.configureFlutterEngine(flutterEngine)
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine, "listTile", ListTileNativeAdFactory(this)
        )
        // Exposes launch intent extras to Dart for emulator proof runs.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "roidnet/launch")
            .setMethodCallHandler { call, result ->
                if (call.method == "extras") {
                    val map = HashMap<String, Any>()
                    intent?.extras?.keySet()?.forEach { key ->
                        val value = intent.extras?.get(key)
                        if (value is String || value is Boolean || value is Int) {
                            map[key] = value as Any
                        }
                    }
                    result.success(map)
                } else {
                    result.notImplemented()
                }
            }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "listTile")
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
