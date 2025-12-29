-dontwarn java.util.**
-dontwarn java.nio.file.**
-keep class java.util.** { *; }
-keep class java.nio.file.** { *; }

# Midtrans SDK
-keep class com.midtrans.** { *; }
-dontwarn com.midtrans.**