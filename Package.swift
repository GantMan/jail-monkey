// swift-tools-version: 6.0
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.87). CocoaPods users are unaffected; see the podspec.
//
// The two React Native packages are resolved by the autolinker relative to
// build/generated/autolinking/libs/JailMonkey in the app, so this manifest does
// not resolve in a bare clone of this repository.
let package = Package(
    name: "JailMonkey",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "JailMonkey", targets: ["JailMonkey"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
    ],
    targets: [
        .target(
            name: "JailMonkey",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
            ],
            path: "JailMonkey",
            publicHeadersPath: ".",
            // Package targets do not inherit the app's build settings. Without
            // this the module compiles as an old-architecture one.
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
            ],
            linkerSettings: [
                .linkedFramework("CoreLocation"),
                .linkedFramework("Foundation"),
                .linkedFramework("UIKit"),
            ]
        ),
    ],
    cxxLanguageStandard: .cxx20
)
