# Keep kotlinx.serialization models
-keepattributes *Annotation*, InnerClasses
-dontnote kotlinx.serialization.AnnotationsKt
-keepclassmembers class kotlinx.serialization.json.** {
    *** Companion;
}
-keepclasseswithmembers class kotlinx.serialization.json.** {
    kotlinx.serialization.KSerializer serializer(...);
}
-keep,includedescriptorclasses class com.abesti.player.model.**$$serializer { *; }
-keepclassmembers class com.abesti.player.model.** {
    *** Companion;
}
-keepclasseswithmembers class com.abesti.player.model.** {
    kotlinx.serialization.KSerializer serializer(...);
}

# Keep AppWidget receivers, audio service & Media3 session/notification internals
-keep class com.abesti.player.widget.** { *; }
-keep class com.abesti.player.audio.** { *; }
-keep class androidx.media3.session.** { *; }
-keep class androidx.media3.exoplayer.** { *; }
-keep class androidx.media3.common.** { *; }
