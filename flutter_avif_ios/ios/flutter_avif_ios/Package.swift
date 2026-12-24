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
        // Prebuilt static library (libavif + dav1d + rav1e, Rust bindings): the zip is
        // flutter_avif_ios/ios/FlutterAvif.xcframework.zip at the commit in the url.
        // The device slice is built by rust/build_ios.sh, the simulator slice is the
        // upstream 3.1.0 binary. The podspec (CocoaPods) unzips the same file from
        // the package directory. After a rebuild, update url and checksum here:
        // see "Updating the iOS binary" in the repository README.
        .binaryTarget(
            name: "FlutterAvif",
            url: "https://raw.githubusercontent.com/Combatx/flutter_avif_platform_interface/652a5a8f842fbe5b8db8c3b7f50023e4bbf56016/flutter_avif_ios/ios/FlutterAvif.xcframework.zip",
            checksum: "c69ef71455ab300a146660fbceb4dca65f9790c8ccd4640266bdc94d871cd700"
        )
    ]
)
