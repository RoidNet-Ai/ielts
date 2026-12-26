import 'dart:convert';
import 'dart:io';
import 'package:integration_test/integration_test_driver.dart';
Future<void> main() => integrationDriver(
      writeResponseOnFailure: true,
      responseDataCallback: (data) async {
        final shots = (data?['shots'] as Map?) ?? {};
        for (final e in shots.entries) {
          final parts = e.key.toString().split('-');
          final dir = 'captures/${parts[0]}-${parts[1]}';
          await Directory(dir).create(recursive: true);
          await File('$dir/${parts.sublist(2).join('-')}.png')
              .writeAsBytes(base64Decode(e.value as String));
        }
      },
    );
