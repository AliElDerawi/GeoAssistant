# Keep rules for the APP when it's the build type the androidTest APK runs against (debug).
#
# R8 shrinks the app without seeing the androidTest APK. Anything only the tests call
# gets removed (e.g. deleteAllReminders(), which the app itself never calls), and the
# tests then fail at runtime with NoSuchMethodError / AbstractMethodError even though
# the build passes. When a test starts calling app code the app doesn't use, add it here.
#
# Don't add this file to release: it stops R8 from shrinking this code in production.

# Data layer the tests call directly or replace with fakes
-keep interface com.udacity.project4.data.dto.ReminderDataSource { *; }
-keep interface com.udacity.project4.data.dto.UserDataSource { *; }
-keep interface com.udacity.project4.data.local.RemindersDao { *; }
-keep class com.udacity.project4.data.local.RemindersDatabase { *; }
-keep class com.udacity.project4.data.local.LocalDB { *; }
-keep class com.udacity.project4.data.repository.** { *; }

# ViewModels the tests drive directly
-keep class com.udacity.project4.features.**.viewModel.** { public *; }

# Test hooks: idling resource and login state
-keep class com.udacity.project4.utils.EspressoIdlingResource { *; }
-keep class com.udacity.project4.utils.AppSharedMethods { *; }
