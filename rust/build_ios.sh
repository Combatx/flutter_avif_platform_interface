#!/bin/sh
# Rebuilds the device (arm64) slice of FlutterAvif.xcframework.zip after a Rust
# change. The simulator slice keeps the upstream binary (single-core encoding).
# Needs: Xcode, brew install cmake meson ninja, rustup target add aarch64-apple-ios
# Afterwards follow "Updating the iOS binary" in the README.
set -eu
cd "$(dirname "$0")"
export IPHONEOS_DEPLOYMENT_TARGET=13.0 CMAKE_POLICY_VERSION_MINIMUM=3.5
export RUSTFLAGS="--remap-path-prefix=$HOME=/home --remap-path-prefix=$PWD=/rust"
cargo rustc --release --locked --target=aarch64-apple-ios --crate-type staticlib
out=$PWD/target/xcframework
zip=$PWD/../flutter_avif_ios/ios/FlutterAvif.xcframework.zip
rm -rf "$out"
mkdir -p "$out"
unzip -q "$zip" -d "$out"
lib=$out/FlutterAvif.xcframework/ios-arm64/libflutter_avif.a
cp target/aarch64-apple-ios/release/libflutter_avif.a "$lib"
strip -S "$lib"
rm "$zip"
(cd "$out" && zip -qr "$zip" FlutterAvif.xcframework)
shasum -a 256 "$zip"
