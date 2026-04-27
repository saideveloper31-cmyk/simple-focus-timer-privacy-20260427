import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() async {
  await integrationDriver(
    onScreenshot: (
      String screenshotName,
      List<int> screenshotBytes, [
      Map<String, Object?>? args,
    ]) async {
      // screenshots フォルダに画像を保存する
      final image = File('screenshots/$screenshotName.png');
      // フォルダが存在しない場合は作成
      image.parent.createSync(recursive: true);
      image.writeAsBytesSync(screenshotBytes);
      return true;
    },
  );
}
