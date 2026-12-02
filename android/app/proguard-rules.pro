# YakurtLife R8 / ProGuard keep-rules for release builds.

# Keep line numbers & source filenames for readable crash stack traces (Sentry / Play Console).
-keepattributes SourceFile,LineNumberTable,*Annotation*,Signature,InnerClasses,EnclosingMethod

# Flutter wrapper & plugin embedding
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class com.yakurtlife.app.MainActivity { *; }

# Google Play Billing (in_app_purchase_android / billingclient)
-keep class com.android.billingclient.** { *; }
-keep class com.android.vending.billing.** { *; }

# ML Kit Translate & Google Play Services Tasks
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.tasks.** { *; }
-keep class com.google.android.gms.internal.mlkit_** { *; }
-dontwarn com.google.mlkit.**

# mobile_scanner + ML Kit Barcode + CameraX
-keep class dev.steenbakker.mobile_scanner.** { *; }
-keep class com.google.mlkit.vision.barcode.** { *; }
-keep class androidx.camera.** { *; }
-keep class * extends androidx.camera.core.impl.Quirk

# flutter_local_notifications + Gson (scheduled notifications & boot receiver serialization)
-keep class com.dexterous.flutterlocalnotifications.** { *; }
-keep class com.google.gson.** { *; }
-keepclassmembers class com.dexterous.flutterlocalnotifications.models.** { *; }

# Drift / sqlite3_flutter_libs native bindings
-keep class eu.simonbinder.sqlite3_flutter_libs.** { *; }
-keep class com.sun.jna.** { *; }
-dontwarn com.sun.jna.**

# Google Sign-In & Health Connect
-keep class com.google.android.gms.auth.** { *; }
-keep class androidx.health.connect.** { *; }

# Sentry (prepared for Phase 4B)
-keep class io.sentry.** { *; }
-dontwarn io.sentry.**
