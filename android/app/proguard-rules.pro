-keep class io.flutter.** { *; }
-dontwarn io.flutter.**
-keepattributes *Annotation*, Signature, InnerClasses, EnclosingMethod
-dontwarn com.google.android.play.core.**
-keepclassmembers enum * { *; }

# R8 full mode must not strip reflective WorkManager/Room/Startup
# classes (fleet crash lesson: WorkDatabase_Impl missing at startup).
-keep class androidx.work.** { *; }
-keep class androidx.room.** { *; }
-keep class androidx.startup.** { *; }
-keep class * extends androidx.room.RoomDatabase { *; }
-keep class **_Impl { *; }
-dontwarn androidx.work.**
-dontwarn androidx.room.**
# Google Mobile Ads / RevenueCat reflective surfaces.
-keep class com.google.android.gms.ads.** { *; }
-dontwarn com.google.android.gms.ads.**
-keep class com.revenuecat.** { *; }
-dontwarn com.revenuecat.**

# Native-ad factory + UMP reflective surfaces (release proof: native
# test ads failed with Internal error without these keeps).
-keep class io.flutter.plugins.googlemobileads.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**
-keep class com.google.android.ump.** { *; }
-dontwarn com.google.android.ump.**
-keep class com.roidnet.ielts.ListTileNativeAdFactory { *; }
