# Change Log

## [Unreleased]

### Added
- Swift Package Manager support for React Native 0.87 and higher. The package now ships `Package.swift` at its root, so apps that use React Native's SwiftPM integration (`npx react-native spm add --deintegrate`) pick it up without a Podfile or extra steps. The Sift iOS SDK comes from the `sift-ios` package at the same version as the CocoaPods path (2.2.8), and the SDK privacy manifest is included. Tested on React Native 0.87.1 and 0.88.2; the integration is experimental in React Native. CocoaPods is unchanged and remains the default, and Expo apps should stay on CocoaPods for now

## [2.0.0] - 2026-12-10

### Added
- `setPageName(pageName)` to report the current screen name on both iOS and Android, restoring the API that was removed in 1.0.0 without a changelog entry. The name is attached to app state events, is kept across background and foreground, and each call requests one collection (app state plus device properties). Pass `null` or an empty string to clear it

### Changed
- Upgraded `sift-android` to version `1.4.0`, which adds the manual screen name API that `setPageName` now uses on Android, so clearing the name behaves the same on both platforms.
- The Sift iOS SDK (2.2.8) now ships inside the package and is compiled as part of the `SiftReactNative` pod, so apps no longer add `pod 'Sift'` to their Podfile. CocoaPods trunk is read-only and its last Sift pod, 2.2.7, does not build with Xcode 27. The SDK's privacy manifest is included as the `SiftReactNativePrivacy` resource bundle.
- **Migration:** remove the `pod 'Sift'` line from `ios/Podfile` and run `pod install`. Keeping it fails the build with duplicate symbol errors.
- The minimum iOS version is now 15.0, as required by Sift iOS SDK 2.2.8.
- The minimum supported React Native version is now 0.76 (0.74 and 0.75 may work but are not tested). The README previously said 0.60.

### Fixed
- The iOS module no longer fails to compile in apps without C++ modules (`use of '@import' when C++ modules are disabled`). The Sift SDK headers are now imported only from Objective-C, so no Podfile workaround is needed, with or without `use_frameworks!`.

## [1.0.0] - 2025-10-20

### Added
- Support for React Native 0.81.1
- Support for React 19.1.0
- Yarn 3.6.1 (Berry) with Plug'n'Play support
- Turbo for monorepo build orchestration
- Lefthook for git hooks management
- TypeScript 5.9.2 support
- ESLint 9.x with flat config format
- Modern ESM package exports
- PrivacyInfo.xcprivacy for iOS App Store compliance

### Changed
- **BREAKING**: Migrated from React Native 0.62.2 to 0.81.1
- **BREAKING**: Migrated from React 16.11.0 to 19.1.0
- **BREAKING**: Migrated iOS implementation from Objective-C (`.m`) to Objective-C++ (`.mm`)
- **BREAKING**: Migrated Android example app from Java to Kotlin
- **BREAKING**: Migrated build system from `@react-native-community/bob` to `react-native-builder-bob` v0.40.13
- **BREAKING**: Migrated package manager from Yarn 1.x to Yarn 3.6.1
- Updated example app from JavaScript to TypeScript
- Updated example app name from `sample` to `SiftReactNativeExample`
- Migrated iOS example app from Objective-C to Swift
- Updated all development dependencies to latest versions
- Updated Gradle and Android build configuration
- Updated iOS Podfile and dependencies
- Modernized project structure and configuration files

### Removed
- Old React Native architecture files (Flipper, JNI, C++ components)
- Buck build system files
- Flow configuration (`.flowconfig`)
- Xcode project files from repository (now managed by example app)

### Fixed
- Updated to latest Sift iOS SDK
- Improved build system reliability
- Enhanced TypeScript type definitions
- Better monorepo support with workspace configuration

## [0.1.15] - 2025-04-23

- Upgraded `sift-android` to version `1.3.0`.

## [0.1.13] - 2024-09-03

### Fixed

- Fixed non-compatible kotlin versions in example application that resulted in a build error for android.
