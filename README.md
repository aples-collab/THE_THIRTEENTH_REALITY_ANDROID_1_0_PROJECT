# THE THIRTEENTH REALITY Android 1.0

Android WebView wrapper for the existing game HTML. The embedded HTML is preserved as supplied.

## Build via GitHub Actions
1. Create a private GitHub repository.
2. Add the extracted project contents to the repository root and push to `main`.
3. Open Actions -> Build Android APK -> Run workflow.
4. Open the completed run and download `THE-THIRTEENTH-REALITY-Android-debug-APK` from Artifacts.

Requirements: Android SDK 35, JDK 17, Gradle 8.9. App minSdk 26.

The workflow performs static JavaScript syntax checks and compiles a debug APK. Device runtime testing remains required.
