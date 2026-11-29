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

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# Ignore missing classes from Java compiler API and ErrorProne annotations
-dontwarn javax.lang.model.**
-dontwarn com.google.errorprone.annotations.**
-dontwarn javax.lang.model.element.Modifier

-dontwarn javax.annotation.**

# Navigation reads app:argType by class name (Class.forName) when it inflates the nav
# graph, so nav argument classes must keep their names or release crashes at launch
# with ClassNotFoundException (e.g. ReminderDataItem in main_navigation.xml).
# Covers every Parcelable/Serializable in the app, so new nav arguments are safe too.
-keepnames class com.udacity.project4.** implements android.os.Parcelable
-keepnames class com.udacity.project4.** implements java.io.Serializable
