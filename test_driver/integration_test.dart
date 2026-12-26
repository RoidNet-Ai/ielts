import 'dart:io';
import 'package:integration_test/integration_test_driver.dart';
Future<void> main() => integrationDriver(
      onScreenshot: (name, bytes) async {
        final f = File('captures/$name.png');
        await f.parent.create(recursive: true);
        await f.writeAsBytes(bytes);
        return true;
      },
    );
