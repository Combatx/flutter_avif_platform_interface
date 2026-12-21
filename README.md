# flutter_avif

A flutter plugin to view and encode avif images.

> **This is a fork of [yekeskin/flutter_avif](https://github.com/yekeskin/flutter_avif).**
> All credit for the plugin, its native bindings and its API goes to the original
> author, Yunus Emre Keskin ([@yekeskin](https://github.com/yekeskin)), and to the
> contributors of the original repository. This fork only carries the compatibility
> changes listed below and stays under the same [MIT License](LICENSE).
> For the original package, issues and new features, please use the
> [original repository](https://github.com/yekeskin/flutter_avif) and
> [pub.dev](https://pub.dev/packages/flutter_avif).

## Changes in this fork

Based on upstream release 3.1.0:

- **protobuf 6 compatibility.** The Dart message classes in
  `flutter_avif_platform_interface/lib/models` are regenerated with
  `protoc_plugin` 25.1.0 from the unchanged `protobuf/*.proto` files, so the
  plugin resolves together with packages that require `package:protobuf` ^6
  (the upstream code requires ^3 and does not compile against 6). The wire
  format is unchanged, so the native libraries are used as they are.

No native code (Rust, libavif, dav1d, rav1e) is modified.

## Using this fork

Depend on `flutter_avif` from pub.dev as usual, and override the packages
changed here with a git dependency pinned to a commit of this fork:

```yaml
dependencies:
  flutter_avif: 3.1.0

dependency_overrides:
  flutter_avif_platform_interface:
    git:
      url: https://github.com/Combatx/flutter_avif_platform_interface.git
      path: flutter_avif_platform_interface
      ref: <commit>
```

## Installation

To add the flutter_avif to your Flutter application follow the [installation instructions](https://pub.dev/packages/flutter_avif/install) on pub.dev.

## Usage

AvifImage widget has a similar api as Flutter Image widget.

```dart
import 'package:flutter_avif/flutter_avif.dart';

AvifImage.file(
    file,
    height: 200,
    fit: BoxFit.contain,
),

AvifImage.asset(
    "test.avif",
    height: 200,
    fit: BoxFit.contain,
),

AvifImage.network(
    "https://test.com/test.avif",
    height: 200,
    fit: BoxFit.contain,
),
```
For documentation on widget properties, please refer to <https://api.flutter.dev/flutter/widgets/Image-class.html>.

The package also provides `CachedNetworkAvifImage` for caching network images.

```dart
import 'package:flutter_avif/flutter_avif.dart';

CachedNetworkAvifImage(
    "https://test.com/test.avif",
    height: 200,
    fit: BoxFit.contain,
)
```

## Encoding

To convert an image to avif:

```dart
import 'package:flutter_avif/flutter_avif.dart';

final asset = await rootBundle.load("asset.gif");
final avifBytes = await encodeAvif(asset.buffer.asUint8List());
final outputFile = File('output.avif');
outputFile.writeAsBytes(avifBytes);
```
```dart
import 'package:flutter_avif/flutter_avif.dart';

final inputFile = File('input.png');
final inputBytes = await inputFile.readAsBytes();
final avifBytes = await encodeAvif(inputBytes);
final outputFile = File('output.avif');
outputFile.writeAsBytes(avifBytes);
```

## Decoding

decodeAvif function can be used to decode an avif file to a list of dart:ui [Image](https://api.flutter.dev/flutter/dart-ui/Image-class.html):

```dart
import 'package:flutter_avif/flutter_avif.dart';

final bytes = await rootBundle.load('asset.avif');
final frames = await decodeAvif(bytes.buffer.asUint8List());
```
decodeAvif functions return a list of [AvifFrameInfo](https://pub.dev/documentation/flutter_avif/latest/flutter_avif/AvifFrameInfo-class.html) which has the duration and the image of a frame.

## Custom Animation Controller

`AvifAnimation` can be used together with an `AnimationController` to manipulate the playback of multiframe images.

```dart
import 'package:flutter_avif/flutter_avif.dart';

AnimationController controller = AnimationController(vsync: this);

AvifAnimation(
    controller: controller,
    image: const AssetAvifImage('multiframe.avif'),
    onLoaded: (duration, fps) {
        controller.forward(); // play the animation
    },
),
```

## Credits

- Original plugin: [flutter_avif](https://github.com/yekeskin/flutter_avif) by Yunus Emre Keskin and contributors, MIT License.
- Third-party components bundled by the original plugin are listed in [ACKNOWLEDGEMENTS.md](ACKNOWLEDGEMENTS.md) (libavif, dav1d, rav1e and others, under their own licenses).
