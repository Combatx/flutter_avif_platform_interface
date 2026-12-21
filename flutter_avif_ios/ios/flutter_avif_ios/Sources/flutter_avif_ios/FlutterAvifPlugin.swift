import Flutter
import UIKit

#if canImport(flutter_avif_ios_c)
  // Swift Package Manager: the C declarations live in their own target.
  // CocoaPods: they are public headers of this pod, visible without an import.
  import flutter_avif_ios_c
#endif

@objc(FlutterAvifPlugin)
public class FlutterAvifPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    // References every Rust FFI function, so the linker keeps them in the app
    // binary: Dart finds them with DynamicLibrary.executable().
    _ = dummy_method_to_enforce_bundling()

    let channel = FlutterMethodChannel(
      name: "flutter_avif", binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(FlutterAvifPlugin(), channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    if call.method == "getPlatformVersion" {
      result("iOS " + UIDevice.current.systemVersion)
    } else {
      result(FlutterMethodNotImplemented)
    }
  }
}
