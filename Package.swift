// swift-tools-version: 6.0
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.87). CocoaPods users are unaffected and keep building
// through SiftReactNative.podspec with the SDK sources vendored in ios/vendor.
//
// React Native resolves this manifest through a symlink at
// <app>/ios/build/generated/autolinking/libs/SiftReactNative, so the relative
// paths below point at the app's prebuilt React Native (build/xcframeworks)
// and its codegen output (build/generated/ios).
//
// The Sift iOS SDK comes from its own package. Keep the version equal to
// ios/vendor/sift-ios/VERSION; scripts/vendor-sift-ios.sh bumps both.
//
// The package name, the product name and package.json swiftpmConfig.name must stay equal.

let package = Package(
    name: "SiftReactNative",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SiftReactNative", targets: ["SiftReactNativeModule"])
    ],
    dependencies: [
        .package(url: "https://github.com/SiftScience/sift-ios.git", exact: "2.2.8"),
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios")
    ],
    targets: [
        // Not named SiftReactNative: SwiftPM would take ios/SiftReactNative.h as
        // an umbrella header and reject the vendor directory next to it.
        .target(
            name: "SiftReactNativeModule",
            dependencies: [
                .product(name: "sift-ios", package: "sift-ios"),
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode")
            ],
            path: "ios",
            // The vendored SDK copy is for CocoaPods only; SwiftPM links the
            // sift-ios package instead, so the SDK is not compiled twice.
            exclude: ["vendor"],
            // sift-ios 2.2.8 declares its privacy manifest outside its target
            // directory, so SwiftPM drops it; ship the vendored copy instead.
            // TODO: drop this copy once the pinned sift-ios release keeps the manifest
            // in Sift/ (the sift-ios fix moves it there), or apps carry two identical
            // Sift manifests.
            resources: [.copy("vendor/sift-ios/PrivacyInfo.xcprivacy")],
            // No public headers: React Native finds the module by class name.
            // ios/include (must exist) holds no headers, so the generated module map
            // does not cover ios/, the vendored Sift.h or the codegen headers.
            publicHeadersPath: "include",
            cSettings: [
                .define("RCT_NEW_ARCH_ENABLED")
            ],
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED"),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release))
            ],
            linkerSettings: [
                .linkedFramework("CoreLocation"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("CoreTelephony")
            ]
        )
    ],
    cxxLanguageStandard: .cxx20
)
