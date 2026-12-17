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
