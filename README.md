# Skeleton App: Unity × Flutter

A starter template for building an Android application with **Flutter + Unity**.

The project uses Flutter for the application layer and Unity for the game/3D layer.

## Tech Stack

* Flutter
* FVM
* Riverpod
* GoRouter
* Unity 6
* `flutter_embed_unity`
* Android
* Kotlin / Gradle

---

# Project Structure

```text
SkeletonApp/
│
├── flutter_app/
│   ├── lib/
│   ├── android/
│   ├── pubspec.yaml
│   └── ...
│
├── SkeletonApp_Unity6/
│   ├── Assets/
│   ├── Packages/
│   ├── ProjectSettings/
│   └── ...
│
├── .gitignore
└── README.md
```

### Important

The `unityLibrary` directory is **generated** when the Unity project is exported for Flutter.

It is intentionally not stored in Git.

```text
flutter_app/android/unityLibrary/
```

must be generated locally when setting up the project.

The Unity project itself is stored in:

```text
SkeletonApp_Unity6/
```

---

# Requirements

Install the following before starting:

* Git
* Flutter
* FVM
* Android Studio
* Android SDK
* Unity 6
* Android Build Support for Unity

Verify Flutter:

```bash
flutter doctor
```

Verify FVM:

```bash
fvm --version
```

---

# 1. Clone the Repository

```bash
git clone <repository-url>
cd SkeletonApp
```

---

# 2. Set Up Flutter

Go into the Flutter project:

```bash
cd flutter_app
```

Install the Flutter version configured by the project:

```bash
fvm install
```

Then:

```bash
fvm flutter pub get
```

Verify:

```bash
fvm flutter --version
```

---

# 3. Flutter Architecture

The Flutter application uses:

* **Riverpod** for state management
* **GoRouter** for navigation

The existing architecture should not be changed without considering the impact on the template.

Main application code is located inside:

```text
flutter_app/lib/
```

---

# 4. Open the Unity Project

Open:

```text
SkeletonApp_Unity6/
```

using the required Unity version.

Make sure the Unity project is opened with the same Unity version used to create the template.

Do not upgrade or downgrade Unity automatically.

---

# 5. Install Flutter Embed

The Unity project uses:

```text
flutter_embed_unity
```

Make sure the required Flutter Embed package is installed according to the project's Unity version.

For Unity 6, use the Unity 6 Android implementation.

On the Flutter side, check:

```text
flutter_app/pubspec.yaml
```

for the required Flutter Embed dependencies.

Then run:

```bash
fvm flutter pub get
```

---

# 6. Export Unity to Flutter

The Unity project does **not** directly become the Flutter application.

Instead, Unity generates an Android library that Flutter consumes.

The expected flow is:

```text
SkeletonApp_Unity6/
        │
        │ Flutter Embed export
        ▼
flutter_app/android/unityLibrary/
```

From Unity, use the Flutter Embed export functionality to generate the Android Unity library.

The generated directory should be:

```text
flutter_app/android/unityLibrary/
```

After exporting, verify that the directory exists.

---

# 7. Android Configuration

The Flutter Android application must include the generated Unity module.

Check:

```text
flutter_app/android/settings.gradle.kts
```

The Unity module should be included:

```kotlin
include(":unityLibrary")
```

Then check:

```text
flutter_app/android/app/build.gradle.kts
```

The Flutter Android application should depend on Unity:

```kotlin
dependencies {
    implementation(project(":unityLibrary"))
}
```

---

# 8. Kotlin Incremental Compilation

If the Unity Flutter Embed Android plugin produces a Kotlin incremental cache error such as:

```text
Could not close incremental caches
```

add the following to:

```text
flutter_app/android/gradle.properties
```

```properties
kotlin.incremental=false
```

This disables Kotlin incremental compilation for the project.

After changing this, clean the Flutter project:

```bash
fvm flutter clean
```

Then:

```bash
fvm flutter pub get
```

---

# 9. Run the Application

From:

```text
flutter_app/
```

run:

```bash
fvm flutter run
```

The expected architecture is:

```text
Flutter Application
        │
        ├── Home
        ├── Game
        └── Settings
                │
                ▼
        Unity Integration
                │
                ▼
          Unity Engine
```

---

# 10. Regenerating `unityLibrary`

If you clone this repository on another machine, you should expect:

```text
flutter_app/android/unityLibrary/
```

to be missing.

This is normal.

Regenerate it by opening:

```text
SkeletonApp_Unity6/
```

in Unity and using the Flutter Embed export process.

Then verify:

```text
flutter_app/
└── android/
    └── unityLibrary/
```

exists before running the Flutter application.

---

# 11. Git Workflow

The repository stores the source projects and configuration.

It does **not** store generated build/cache files.

### Commit

```bash
git add .
git commit -m "feat: your change"
git push origin main
```

### Do not commit

```text
flutter_app/build/
flutter_app/.dart_tool/
flutter_app/android/build/
flutter_app/android/.gradle/
flutter_app/android/.kotlin/

SkeletonApp_Unity6/Library/
SkeletonApp_Unity6/Temp/
SkeletonApp_Unity6/Logs/
SkeletonApp_Unity6/UserSettings/
SkeletonApp_Unity6/obj/
```

The generated Unity Android library is also excluded:

```text
flutter_app/android/unityLibrary/
```

---

# 12. Troubleshooting

## `unityLibrary` does not exist

Open the Unity project and run the Flutter Embed Android export again.

Expected:

```text
flutter_app/android/unityLibrary/
```

---

## Kotlin incremental cache error

Add:

```properties
kotlin.incremental=false
```

to:

```text
flutter_app/android/gradle.properties
```

Then:

```bash
fvm flutter clean
fvm flutter pub get
fvm flutter run
```

---

## Unity version mismatch

Check the Unity version used by the template.

Do not open the project with a different Unity major version unless you intentionally want to migrate the project.

---

# Development Flow

For normal development:

```text
1. Pull latest repository
        ↓
2. Open Unity project if Unity changes are needed
        ↓
3. Export Unity → unityLibrary
        ↓
4. Run Flutter
        ↓
5. Develop Flutter / Unity
        ↓
6. Test Android
        ↓
7. Commit source changes
        ↓
8. Push to GitHub
```

The important principle is:

```text
Unity Project
      │
      │ generates
      ▼
unityLibrary
      │
      │ consumed by
      ▼
Flutter Android App
```

`SkeletonApp_Unity6` is the **source of truth** for Unity.

`unityLibrary` is a **generated integration artifact**.
