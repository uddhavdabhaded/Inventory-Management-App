import 'dart:io';

import 'package:image/image.dart' as img;

void main(List<String> args) {
  final projectRoot = Directory.current.path;
  final iconDir = Directory('$projectRoot/assets/app_icon');
  final sourcePath = '${iconDir.path}/source.png';
  final outIconPath = '${iconDir.path}/app_icon.png';
  final outForegroundPath = '${iconDir.path}/app_icon_foreground.png';

  if (!File(sourcePath).existsSync()) {
    stderr.writeln('Missing source icon at: $sourcePath');
    stderr.writeln(
        'Put your source image there, then rerun: dart run tool/generate_app_icon.dart');
    exitCode = 2;
    return;
  }

  final bytes = File(sourcePath).readAsBytesSync();
  final decoded = img.decodeImage(bytes);
  if (decoded == null) {
    stderr.writeln('Could not decode image: $sourcePath');
    exitCode = 3;
    return;
  }

  final square = _centerCropToSquare(decoded);
  final icon1024 = img.copyResize(
    square,
    width: 1024,
    height: 1024,
    interpolation: img.Interpolation.cubic,
  );

  iconDir.createSync(recursive: true);
  File(outIconPath).writeAsBytesSync(img.encodePng(icon1024));

  // Adaptive icon foreground: transparent canvas with padding for safe maskable area.
  final foreground = img.Image(width: 1024, height: 1024, numChannels: 4);
  img.fill(foreground, color: img.ColorUint8.rgba(0, 0, 0, 0));

  const foregroundSize = 820; // ~80% of 1024 for safe maskable area
  final fgResized = img.copyResize(
    icon1024,
    width: foregroundSize,
    height: foregroundSize,
    interpolation: img.Interpolation.cubic,
  );
  final offset = ((1024 - foregroundSize) / 2).round();
  img.compositeImage(foreground, fgResized, dstX: offset, dstY: offset);

  File(outForegroundPath).writeAsBytesSync(img.encodePng(foreground));

  stdout.writeln('Wrote: $outIconPath');
  stdout.writeln('Wrote: $outForegroundPath');
}

img.Image _centerCropToSquare(img.Image input) {
  final size = input.width < input.height ? input.width : input.height;
  final x = ((input.width - size) / 2).round();
  final y = ((input.height - size) / 2).round();
  return img.copyCrop(input, x: x, y: y, width: size, height: size);
}

