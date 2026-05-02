# Flutter 混淆规则（R8 兼容）
# Flutter 特定规则 - 保留 Flutter 引擎核心类
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Google Play Core 库（运行时动态加载，编译时不可见，需忽略警告）
-dontwarn com.google.android.play.core.**
-keep class com.google.android.play.core.** { *; }

# 保留 R8 内部类
-keep class com.android.tools.r8.**  { *; }
-dontwarn com.android.tools.r8.**

# 保留 Java 反射和注解相关属性
-keepattributes Signature
-keepattributes *Annotation*
-keepattributes EnclosingMethod
-keepattributes InnerClasses
-keepattributes RuntimeVisibleAnnotations
-keepattributes RuntimeInvisibleAnnotations
-keepattributes RuntimeVisibleParameterAnnotations
-keepattributes RuntimeInvisibleParameterAnnotations

# 保留行号信息（便于调试混淆后的堆栈）
-keepattributes SourceFile,LineNumberTable

# 保留 Kotlin Metadata（支持反射场景）
-keep class kotlin.Metadata { *; }

# 保留 Parcable
-keepclassmembers class * implements android.os.Parcelable {
    public static final ** CREATOR;
}
