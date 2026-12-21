// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_avif_ios",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "flutter-avif-ios", targets: ["flutter_avif_ios"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        // Plugin class (Swift). Calls into the C target so the Rust symbols of the
        // static library stay in the app binary (Dart looks them up with
        // DynamicLibrary.executable()).
        .target(
            name: "flutter_avif_ios",
            dependencies: [
                "flutter_avif_ios_c",
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        ),
        // C declarations of the Rust FFI functions (flutter_avif.h). Swift and C
        // cannot share one Swift Package target, hence the separate target.
        .target(
            name: "flutter_avif_ios_c",
            dependencies: ["FlutterAvif"],
            publicHeadersPath: "include"
        ),
        // Prebuilt static library (libavif + dav1d + rav1e, Rust bindings), unchanged
        // from upstream: the zip is flutter_avif_ios/ios/FlutterAvif.xcframework.zip
        // at commit 513c918 ("release 3.1.0"), which this fork shares with
        // https://github.com/yekeskin/flutter_avif. The same file at the same commit
        // in the upstream repository has the same SHA-256, so the checksum below
        // can be reproduced from either repository:
        //   shasum -a 256 FlutterAvif.xcframework.zip
        // The podspec (CocoaPods) unzips the same file from the package directory.
        // After a native rebuild (rust/makefile), update url and checksum here:
        // see "Updating the iOS binary" in the repository README.
        .binaryTarget(
            name: "FlutterAvif",
            url: "https://raw.githubusercontent.com/Combatx/flutter_avif_platform_interface/513c918e4f881a1c08600149a56ac2e604863f79/flutter_avif_ios/ios/FlutterAvif.xcframework.zip",
            checksum: "777c0d4137bad8e8afba371238fe2a422d8bb7c041d72f4a5d196bc4cf763d4e"
        )
    ]
)
