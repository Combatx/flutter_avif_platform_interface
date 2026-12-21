import 'dart:typed_data';

import 'package:flutter_avif_platform_interface/models/avif_info.pb.dart';
import 'package:flutter_avif_platform_interface/models/encode_frame.pb.dart';
import 'package:flutter_avif_platform_interface/models/encode_request.pb.dart';
import 'package:flutter_avif_platform_interface/models/frame.pb.dart';
import 'package:flutter_avif_platform_interface/models/key_request.pb.dart';
import 'package:flutter_test/flutter_test.dart';

/// The models are regenerated for package:protobuf 6. Every field gets a
/// distinct, non-default value, so a dropped, swapped or renumbered field in
/// the regenerated code fails the roundtrip; the fixed byte vector pins the
/// wire format the native side (Rust, protobuf 3.7) reads.
void main() {
  test('EncodeRequest roundtrip keeps every field', () {
    final request = EncodeRequest(
      width: 3000000000, // uint32 above 2^31
      height: 4000000000,
      speed: -3, // sint32
      maxThreads: 4,
      timescale: 7,
      maxQuantizer: 40,
      minQuantizer: 25,
      maxQuantizerAlpha: 41,
      minQuantizerAlpha: 26,
      imageList: [
        EncodeFrame(data: Uint8List.fromList([1, 2, 3]), durationInTimescale: 5),
        EncodeFrame(data: Uint8List.fromList([4]), durationInTimescale: 6),
      ],
      exifData: Uint8List.fromList([0x45, 0x78, 0x69, 0x66]),
    );
    final back = EncodeRequest.fromBuffer(request.writeToBuffer());
    expect(back.width, 3000000000);
    expect(back.height, 4000000000);
    expect(back.speed, -3);
    expect(back.maxThreads, 4);
    expect(back.timescale, 7);
    expect(back.maxQuantizer, 40);
    expect(back.minQuantizer, 25);
    expect(back.maxQuantizerAlpha, 41);
    expect(back.minQuantizerAlpha, 26);
    expect(back.imageList.map((f) => f.data), [
      [1, 2, 3],
      [4]
    ]);
    expect(back.imageList.map((f) => f.durationInTimescale), [5, 6]);
    expect(back.exifData, [0x45, 0x78, 0x69, 0x66]);
  });

  test('EncodeRequest with an empty imageList stays empty', () {
    final back = EncodeRequest.fromBuffer(
        EncodeRequest(width: 1, height: 1).writeToBuffer());
    expect(back.imageList, isEmpty);
  });

  test('wire format is unchanged (fixed bytes, field numbers from the .proto)',
      () {
    // EncodeRequest{width: 1 (field 1 varint), speed: -1 (field 3 zigzag sint32 = 1)}
    expect(EncodeRequest(width: 1, speed: -1).writeToBuffer(), [0x08, 0x01, 0x18, 0x01]);
    // Frame{data: [9] (field 1 bytes), width: 2 (field 3 varint)}
    expect(Frame(data: [9], width: 2).writeToBuffer(), [0x0A, 0x01, 0x09, 0x18, 0x02]);
    // EncodeRequest.image_list (field 10, length-delimited) with one EncodeFrame
    // {data: [1] (field 1), duration_in_timescale: 5 (field 2)}.
    expect(
        EncodeRequest(imageList: [
          EncodeFrame(data: [1], durationInTimescale: 5)
        ]).writeToBuffer(),
        [0x52, 0x05, 0x0A, 0x01, 0x01, 0x10, 0x05]);
    // EncodeRequest.exif_data (field 11, bytes).
    expect(EncodeRequest(exifData: [1]).writeToBuffer(), [0x5A, 0x01, 0x01]);
    // AvifInfo bytes as produced by the native decoder: width 2, height 3, image_count 4.
    final info = AvifInfo.fromBuffer([0x08, 0x02, 0x10, 0x03, 0x18, 0x04]);
    expect([info.width, info.height, info.imageCount], [2, 3, 4]);
  });

  test('Frame, AvifInfo and KeyRequest roundtrip', () {
    final frame = Frame.fromBuffer(
        Frame(data: [9], duration: 0.5, width: 2, height: 3).writeToBuffer());
    expect([frame.data, frame.duration, frame.width, frame.height],
        [[9], 0.5, 2, 3]);
    final info = AvifInfo.fromBuffer(
        AvifInfo(width: 5, height: 6, imageCount: 7, duration: 1.25)
            .writeToBuffer());
    expect([info.width, info.height, info.imageCount, info.duration],
        [5, 6, 7, 1.25]);
    final key = KeyRequest.fromBuffer(
        KeyRequest(key: 'k', data: [7]).writeToBuffer());
    expect([key.key, key.data], ['k', [7]]);
  });
}
