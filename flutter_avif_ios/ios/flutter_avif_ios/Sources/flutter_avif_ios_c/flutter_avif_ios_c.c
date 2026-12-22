// The Rust FFI functions are implemented in the prebuilt static library
// (FlutterAvif.xcframework); this target exposes their declarations and keeps
// them in the app binary.
//
// Dart looks the functions up at runtime with DynamicLibrary.executable(), so
// nothing in native code calls them and the linker would drop them (and with
// them all of libavif) from a release build. A global table marked `used`
// (no_dead_strip on Apple platforms) references every function: the linker
// must pull their object files out of the static library and keep them.
#include "flutter_avif.h"

__attribute__((used)) const void *const flutter_avif_keep_symbols[] = {
    (const void *)decode_single_frame_image,
    (const void *)init_memory_decoder,
    (const void *)reset_decoder,
    (const void *)dispose_decoder,
    (const void *)get_next_frame,
    (const void *)encode_avif,
    // Looked up eagerly when the plugin registers (FlutterAvifImpl); if the
    // linker drops it, FlutterAvifPlatform.api is never set on iOS.
    (const void *)store_dart_post_cobject,
};
