import 'dart:convert';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/services/injection_container.dart';
import '../model/odin_model.dart';
import 'dart:io';
import 'package:flutter/services.dart' show rootBundle;

abstract class OdinDatasrc {
  Future<Map<String, bool>> dependecyChecker();
  Future<OdinModel?> initOdin(String? chachedPath);
  Future<List<String>> listDevices(String odin);
}

class OdinDatasrcImpl implements OdinDatasrc {
  @override
  Future<OdinModel?> initOdin(String? cachedPath) async {
    if (cachedPath != null) {
      //TODO: implant more safty here
      final fromCache = Directory(cachedPath);
      if (fromCache.existsSync()) {
        final bin = File('${fromCache.path}/odin4');
        return OdinModel(path: bin.path);
      }
    }
    try {
      final data = await rootBundle.load('assets/bin/odin4');
      final binDir = Directory('${Directory.systemTemp.path}/odin_gui');
      if (!binDir.existsSync()) {
        binDir.createSync(recursive: true);
      }
      final binFile = File('${binDir.path}/odin4');
      await binFile.writeAsBytes(data.buffer.asUint8List());
      await Process.run('sudo chmod', ['+x', binFile.path]);
      sl<CacheHelper>().cacheOdinPath(binFile.path);
      final odin = OdinModel(path: binFile.path);
      return odin;
    } catch (e) {
      throw BinaryException(message: "Odin4 init Failed", statusCode: -1);
    }
  }

  @override
  Future<List<String>> listDevices(String odin) async {
    final List<String> devices = [];
    final errors = <String>[];
    try {
      final process = await Process.start(odin, ['-l']);
      process.stdout
          .transform(SystemEncoding().decoder)
          .transform(const LineSplitter())
          .listen((line) {
            if (line.trim().isNotEmpty) {
              devices.add(line.trim());
            }
          });
      process.stderr
          .transform(SystemEncoding().decoder)
          .transform(const LineSplitter())
          .listen((err) {
            errors.add(err.trim());
          });
      final exitCode = await process.exitCode;
      if (exitCode != 0) {
        throw BinaryException(
          message: errors.isEmpty ? 'unknown error' : errors.join('\n'),
          statusCode: exitCode,
        );
      }

      return devices;
    } catch (e) {
      throw BinaryException(message: e.toString(), statusCode: -1);
    }
  }

  @override
  Future<Map<String, bool>> dependecyChecker() async {
    try {
      final adbCheck = await Process.run('which', ['adb']);
      final libUsbCheck = await Process.run('ldconfig', ['-p']);
      final adbResultCode = adbCheck.exitCode == 0;
      final libResult = libUsbCheck.stdout.toString().contains('libusb');
      return {'adb': adbResultCode, 'libusb': libResult};
    } catch (e) {
      throw BinaryException(message: e.toString(), statusCode: -1);
    }
  }
}
