
package com.example.practices

import com.example.myapp.biometric.BiometricHandler
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {

    private val channelName = "com.example.app/biometric"

    override fun configureFlutterEngine(
        flutterEngine: FlutterEngine
    ) {
        super.configureFlutterEngine(flutterEngine)

        val handler = BiometricHandler(this)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channelName
        ).setMethodCallHandler { call, result ->

            when (call.method) {

                "checkBiometric" -> {
                    result.success(handler.checkAvailability())
                }

                "authenticate" -> {
                    handler.authenticate { success, message ->
                        if (success) {
                            result.success("success")
                        } else {
                            result.error(
                                "AUTH_ERROR",
                                message,
                                null
                            )
                        }
                    }
                }

                else -> result.notImplemented()
            }
        }
    }
}
