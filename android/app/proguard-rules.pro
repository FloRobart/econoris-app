# Read by the Flutter Gradle plugin for the release builds.

# flutter_local_notifications saves the planned notifications with Gson, to plan them again after a
# restart of the phone: its classes keep their names, so that a new version of the application still
# reads the notifications saved by the previous one.
-keep class com.dexterous.** { *; }

# Gson reads the generic types of the saved lists from the signatures of the classes
-keepattributes Signature
-keepattributes *Annotation*
