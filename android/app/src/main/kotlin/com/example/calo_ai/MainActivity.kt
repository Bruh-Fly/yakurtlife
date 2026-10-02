package com.example.calo_ai

import com.google.android.gms.tasks.Tasks
import com.google.mlkit.common.model.DownloadConditions
import com.google.mlkit.nl.translate.TranslateLanguage
import com.google.mlkit.nl.translate.Translation
import com.google.mlkit.nl.translate.TranslatorOptions
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    companion object {
        private const val CHANNEL = "yakurtlife/device_features"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "translateTexts" -> translateTexts(
                        call.argument<String>("language"),
                        call.argument<List<String>>("texts"),
                        result,
                    )
                    else -> result.notImplemented()
                }
            }
    }

    private fun translateTexts(
        language: String?,
        texts: List<String>?,
        result: MethodChannel.Result,
    ) {
        val targetLanguage = when (language) {
            "vi" -> TranslateLanguage.VIETNAMESE
            "es" -> TranslateLanguage.SPANISH
            "fr" -> TranslateLanguage.FRENCH
            "zh" -> TranslateLanguage.CHINESE
            "hi" -> TranslateLanguage.HINDI
            "ar" -> TranslateLanguage.ARABIC
            else -> null
        }
        if (targetLanguage == null || texts == null) {
            result.error("UNSUPPORTED_LANGUAGE", "Recipe language is not supported on device.", null)
            return
        }

        val translator = Translation.getClient(
            TranslatorOptions.Builder()
                .setSourceLanguage(TranslateLanguage.ENGLISH)
                .setTargetLanguage(targetLanguage)
                .build(),
        )
        translator.downloadModelIfNeeded(DownloadConditions.Builder().build())
            .addOnSuccessListener {
                val translationTasks = texts.map { text ->
                    if (text.isBlank()) Tasks.forResult(text) else translator.translate(text)
                }
                Tasks.whenAllSuccess<String>(translationTasks)
                    .addOnSuccessListener { translated ->
                        translator.close()
                        result.success(translated)
                    }
                    .addOnFailureListener { error ->
                        translator.close()
                        result.error("TRANSLATION_FAILED", error.message, null)
                    }
            }
            .addOnFailureListener { error ->
                translator.close()
                result.error("TRANSLATION_MODEL_FAILED", error.message, null)
            }
    }
}
