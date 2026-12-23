# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# 크래시 스택의 줄 번호 보존 (Play Console 이 AAB 의 mapping.txt 로 원래 이름을 복원한다)
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Capacitor 플러그인·RevenueCat 의 keep 규칙은 각 라이브러리가 consumer rules 로 제공한다.

# ML Kit 은 네이티브(.so)가 자바 클래스·메서드를 이름으로 찾는다. 라이브러리 자체 규칙은 일부만 지켜서
# (실측: mlkit_vision_mediapipe.zzhq 의 native 메서드가 제거됨) 배경 제거·얼굴 검출 관련 패키지를 통째로 보존한다.
-keep class com.google.android.gms.internal.mlkit_vision_mediapipe.** { *; }
-keep class com.google.mlkit.vision.mediapipe.** { *; }
-keep class com.google.mlkit.vision.segmentation.** { *; }
-keep class com.google.research.xeno.** { *; }
-keep class com.google.android.gms.internal.mlkit_vision_face_bundled.** { *; }
-keep class com.google.android.gms.vision.face.** { *; }
