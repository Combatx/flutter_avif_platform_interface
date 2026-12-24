#!/bin/sh
# Rebuilds libflutter_avif.so for arm64-v8a and armeabi-v7a after a Rust change.
# x86 and x86_64 (emulators) keep the upstream binaries.
# Needs: brew install cmake meson ninja
#        rustup target add aarch64-linux-android armv7-linux-androideabi
# Usage: ANDROID_NDK_HOME=<sdk>/ndk/28.2.13676358 ./build_android.sh
set -eu
cd "$(dirname "$0")"
NDK=${ANDROID_NDK_HOME:?set ANDROID_NDK_HOME to the NDK folder}
BIN=$(echo "$NDK"/toolchains/llvm/prebuilt/*/bin)
export PATH="$PATH:$BIN" ANDROID_NDK_ROOT="$NDK" CMAKE_POLICY_VERSION_MINIMUM=3.5 CARGO_PROFILE_RELEASE_STRIP=true

build() { # target abi clang
  dir=$PWD/target/$2
  mkdir -p "$dir"
  cat > "$dir/toolchain.cmake" <<EOF
set(ANDROID_ABI $2)
set(ANDROID_PLATFORM android-21)
include($NDK/build/cmake/android.toolchain.cmake)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE BOTH)
EOF
  key=$(echo "$1" | tr - _)
  env "CC_$key=$BIN/$3" "CXX_$key=$BIN/$3++" "AR_$key=$BIN/llvm-ar" \
    "CMAKE_TOOLCHAIN_FILE_$key=$dir/toolchain.cmake" \
    "CARGO_TARGET_$(echo "$key" | tr a-z A-Z)_LINKER=$BIN/$3" \
    cargo build --release --locked --target "$1" --target-dir "$dir"
  cp "$dir/$1/release/libflutter_avif.so" "../flutter_avif_android/android/src/main/jniLibs/$2/"
}

build aarch64-linux-android arm64-v8a aarch64-linux-android21-clang &
arm64=$!
build armv7-linux-androideabi armeabi-v7a armv7a-linux-androideabi21-clang
wait "$arm64"
