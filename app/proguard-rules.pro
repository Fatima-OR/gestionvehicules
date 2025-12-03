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

# Règles ProGuard / R8 supplémentaires pour protéger les éléments sensibles
# 1) Conserver les classes explicitement marquées comme sensibles via l'annotation @Keep
-keep @androidx.annotation.Keep class * { *; }

# NOTE: Les règles suivantes référencent des bibliothèques externes (Gson, Room).
# Dans ce projet actuel ces dépendances ne sont pas ajoutées, ce qui provoque des
# erreurs de validation statique. Les blocs sont donc commentés ci‑dessous.
# Décommentez-les si vous ajoutez ces bibliothèques au build.gradle.

# 2) Conserver les classes de modèles utilisés pour la sérialisation (Gson/Moshi)
# Adapter les packages ci‑dessous si vos modèles sont dans d'autres packages.
#-keepclassmembers class * {
#    @com.google.gson.annotations.SerializedName <fields>;
#}

# 3) Conserver les classes Room (entités, DAOs, Database) si vous utilisez Room
#-keep class androidx.room.** { *; }
#-keepclassmembers class * {
#    @androidx.room.* <methods>;
#}
#-keep @androidx.room.Entity class * { *; }

# Si vous utilisez Gson/Room et que vous ne voulez pas d'erreurs de warning
# lors de la minification, ajoutez ces lignes (décommenter si vous avez ces libs):
-dontwarn com.google.gson.**
-dontwarn androidx.room.**

# 4) Conserver implémentations Parcelable (CREATOR)
-keepclassmembers class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator CREATOR;
}

# 5) Conserver les métadonnées Kotlin nécessaires
-keep class kotlin.Metadata { *; }

# 6) Empêcher les avertissements pour des bibliothèques courantes
-dontwarn okio.**
-dontwarn javax.annotation.**

# 7) Exemple : préserver uniquement les classes sensibles spécifiques
# Remplacez les packages ci‑dessous par les packages réels contenant vos données sensibles
#-keep class com.sleepwell.gestionvehicules.history.** { *; }
#-keep class com.sleepwell.gestionvehicules.model.user.** { *; }

# Notes:
# - Évitez de laisser des clés/constantes sensibles en clair dans le code; ProGuard n'empêche pas la récupération de chaînes littérales.
# - Privilégiez l'annotation @Keep directement dans le code pour marquer les classes/fields à préserver.
