package com.test.cubit.cubit_basic

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import com.test.cubit.cubit_basic.payment.PaymentPlugin
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(engine: FlutterEngine) {
        super.configureFlutterEngine(engine)
        engine.plugins.add(PaymentPlugin())
    }
}