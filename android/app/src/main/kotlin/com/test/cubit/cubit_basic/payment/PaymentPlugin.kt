package com.test.cubit.cubit_basic.payment

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.os.Handler
import android.os.Looper
import android.util.Base64
import android.util.Log
import androidx.annotation.NonNull
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.security.SecureRandom
import javax.crypto.Cipher
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec
import javax.crypto.spec.SecretKeySpec

class PaymentPlugin : FlutterPlugin, ActivityAware, MethodChannel.MethodCallHandler, PluginRegistry.ActivityResultListener {

    companion object {
        private const val CHANNEL_NAME = "com.example.payment/channel"
        private const val PAYMENT_REQUEST_CODE = 1001
        private const val PAYMENT_TIMEOUT = 300000L // 5분
        private const val TAG = "PaymentPlugin"

        // 32바이트 Base64 키 (실제로는 안전하게 교체 필요)
        private const val PRE_SHARED_KEY_B64 = "B+ZQyq92glZuC5KzFUIttic7/ndrDlreiXCeRRhTGUs="
    }

    private lateinit var channel: MethodChannel
    private var activity: Activity? = null
    private var activityBinding: ActivityPluginBinding? = null

    private var methodResult: MethodChannel.Result? = null
    private var paymentStartTime: Long = 0
    private val secureRandom = SecureRandom()
    private var encryptionKey: SecretKey? = null

    // ========== FlutterPlugin 구현 ==========

    override fun onAttachedToEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, CHANNEL_NAME)
        channel.setMethodCallHandler(this)
        initPreSharedKey()
        Log.d(TAG, "Plugin attached to engine")
    }

    override fun onDetachedFromEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        encryptionKey = null
        Log.d(TAG, "Plugin detached from engine")
    }

    // ========== ActivityAware 구현 ==========

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding.activity
        activityBinding = binding
        binding.addActivityResultListener(this)
        Log.d(TAG, "Plugin attached to activity")
    }

    override fun onDetachedFromActivityForConfigChanges() {
        activity = null
        activityBinding?.removeActivityResultListener(this)
        activityBinding = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        activity = binding.activity
        activityBinding = binding
        binding.addActivityResultListener(this)
    }

    override fun onDetachedFromActivity() {
        activity = null
        activityBinding?.removeActivityResultListener(this)
        activityBinding = null
    }

    // ========== MethodCallHandler 구현 ==========

    override fun onMethodCall(@NonNull call: MethodCall, @NonNull result: MethodChannel.Result) {
        when (call.method) {
            "launchPaymentApp" -> {
                methodResult = result

                val amount = call.argument<String>("amount")
                val orderId = call.argument<String>("orderId")
                val productName = call.argument<String>("productName")
                val testMode = call.argument<Boolean>("testMode") ?: false
                val cardNumber = call.argument<String>("cardNumber")

                if (testMode) {
                    simulatePayment(amount, orderId)
                } else {
                    launchPaymentApp(amount, orderId, productName, cardNumber)
                }
            }
            "ping" -> result.success("pong")
            else -> result.notImplemented()
        }
    }

    // ========== ActivityResultListener 구현 ==========

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode == PAYMENT_REQUEST_CODE) {
            val elapsed = System.currentTimeMillis() - paymentStartTime
            if (elapsed > PAYMENT_TIMEOUT) {
                methodResult?.error("TIMEOUT", "결제 시간이 초과되었습니다", null)
                clearSensitiveData()
                methodResult = null
                return true
            }

            when (resultCode) {
                Activity.RESULT_OK -> handlePaymentSuccess(data)
                Activity.RESULT_CANCELED -> {
                    val result = hashMapOf(
                        "status" to "CANCELLED",
                        "message" to "사용자가 결제를 취소했습니다"
                    )
                    methodResult?.success(result)
                }
                else -> handlePaymentFailure(data)
            }

            clearSensitiveData()
            methodResult = null
            return true
        }
        return false
    }

    // ========== 암호화 관련 ==========

    private fun initPreSharedKey() {
        try {
            val raw = Base64.decode(PRE_SHARED_KEY_B64, Base64.NO_WRAP)

            if (raw.size == 32) {
                encryptionKey = SecretKeySpec(raw, "AES")
                Log.d(TAG, "암호화 키 초기화 성공")
            } else {
                Log.e(TAG, "키 길이 오류: ${raw.size}바이트 (32바이트 필요)")
                encryptionKey = null
            }
            raw.fill(0)
        } catch (e: Exception) {
            Log.e(TAG, "키 초기화 실패: ${e.message}")
            encryptionKey = null
        }
    }

    private fun encryptToBase64(plainBytes: ByteArray, key: SecretKey?): String {
        if (key == null) {
            Log.e(TAG, "암호화 키가 null입니다")
            return ""
        }
        return try {
            val cipher = Cipher.getInstance("AES/GCM/NoPadding")
            val iv = ByteArray(12).also { secureRandom.nextBytes(it) }
            cipher.init(Cipher.ENCRYPT_MODE, key, GCMParameterSpec(128, iv))
            val enc = cipher.doFinal(plainBytes)
            val combined = iv + enc
            val result = Base64.encodeToString(combined, Base64.NO_WRAP)
            Log.d(TAG, "카드번호 암호화 성공")
            result
        } catch (e: Exception) {
            Log.e(TAG, "암호화 실패: ${e.message}")
            ""
        } finally {
            plainBytes.fill(0)
        }
    }

    // ========== 결제 로직 ==========

    private fun launchPaymentApp(
        amount: String?,
        orderId: String?,
        productName: String?,
        cardNumber: String?
    ) {
        val currentActivity = activity
        if (currentActivity == null) {
            methodResult?.error("NO_ACTIVITY", "Activity가 없습니다", null)
            clearSensitiveData()
            return
        }

        if (amount.isNullOrBlank() || orderId.isNullOrBlank()) {
            methodResult?.error("INVALID_PARAMS", "필수 파라미터가 누락되었습니다", null)
            clearSensitiveData()
            return
        }

        try {
            val intent = Intent().apply {
                action = "com.example.paymentapp.ACTION_PAYMENT"
                setPackage("com.example.paymentapp")

                putExtra("AMOUNT", amount)
                putExtra("ORDER_ID", orderId)
                putExtra("PRODUCT_NAME", productName ?: "")

                // 카드번호 암호화
                if (!cardNumber.isNullOrEmpty()) {
                    val cardBytes = cardNumber.toByteArray(Charsets.UTF_8)
                    val enc = encryptToBase64(cardBytes, encryptionKey)
                    cardBytes.fill(0)

                    if (enc.isNotEmpty()) {
                        putExtra("CARD_ENC", enc)
                    }
                }
            }

            val activities = currentActivity.packageManager.queryIntentActivities(intent, 0)
            if (activities.isEmpty()) {
                methodResult?.error("APP_NOT_INSTALLED", "결제 앱이 설치되어 있지 않습니다", null)
                clearSensitiveData()
                return
            }

            paymentStartTime = System.currentTimeMillis()
            currentActivity.startActivityForResult(intent, PAYMENT_REQUEST_CODE)

        } catch (e: ActivityNotFoundException) {
            methodResult?.error("APP_NOT_INSTALLED", "결제 앱을 찾을 수 없습니다: ${e.message}", null)
            clearSensitiveData()
        } catch (e: Exception) {
            methodResult?.error("LAUNCH_FAILED", "결제 앱 실행 실패: ${e.message}", null)
            clearSensitiveData()
        }
    }

    private fun handlePaymentSuccess(data: Intent?) {
        try {
            val transactionId = data?.getStringExtra("TRANSACTION_ID") ?: ""
            val approvalNumber = data?.getStringExtra("APPROVAL_NUMBER") ?: ""
            val result = hashMapOf(
                "status" to "SUCCESS",
                "message" to "결제가 완료되었습니다\n승인번호: $approvalNumber",
                "transactionId" to transactionId,
                "timestamp" to System.currentTimeMillis()
            )
            methodResult?.success(result)
        } catch (e: Exception) {
            methodResult?.error("INVALID_RESPONSE", "결제 응답 처리 중 오류 발생: ${e.message}", null)
        }
    }

    private fun handlePaymentFailure(data: Intent?) {
        val errorMessage = data?.getStringExtra("ERROR_MESSAGE") ?: "알 수 없는 오류"
        val errorCode = data?.getStringExtra("ERROR_CODE") ?: "UNKNOWN"
        val result = hashMapOf(
            "status" to "FAILED",
            "message" to errorMessage,
            "errorCode" to errorCode
        )
        methodResult?.success(result)
    }

    private fun simulatePayment(amount: String?, orderId: String?) {
        Handler(Looper.getMainLooper()).postDelayed({
            val result = hashMapOf(
                "status" to "SUCCESS",
                "message" to "결제가 완료되었습니다 (테스트)\n승인번호: TEST-${System.currentTimeMillis().toString().takeLast(6)}",
                "transactionId" to "TEST_TXN_${System.currentTimeMillis()}",
                "timestamp" to System.currentTimeMillis(),
                "amount" to amount,
                "orderId" to orderId
            )
            methodResult?.success(result)
            methodResult = null
        }, 2000)
    }

    private fun clearSensitiveData() {
        System.gc()
    }
}