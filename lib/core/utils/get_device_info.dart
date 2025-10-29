import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

class GetDeviceInfo {
  static final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  static Future<Map<String, String>> getDeviceInfo() async {
    try {
      if (kIsWeb) {
        final webInfo = await _deviceInfo.webBrowserInfo;
        return {
          'deviceModel': webInfo.browserName.name,
          'deviceFingerprint': '${webInfo.platform}-${webInfo.userAgent}',
          'deviceBrand': webInfo.vendor ?? 'web',
          'deviceId': webInfo.appCodeName ?? 'web-app',
          'deviceName': webInfo.appName ?? 'Web Browser',
          'deviceManufacturer': webInfo.vendor ?? 'web',
          'deviceProduct': webInfo.product ?? 'web',
          'deviceSerialNumber':
              webInfo.hardwareConcurrency?.toString() ?? 'unknown',
        };
      }

      if (Platform.isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;
        return {
          'deviceModel': androidInfo.model,
          'deviceFingerprint': androidInfo.fingerprint,
          'deviceBrand': androidInfo.brand,
          'deviceId': androidInfo.id,
          'deviceName': androidInfo.device,
          'deviceManufacturer': androidInfo.manufacturer,
          'deviceProduct': androidInfo.product,
          'deviceSerialNumber': androidInfo.serialNumber,
        };
      }

      if (Platform.isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;
        return {
          'deviceModel': iosInfo.model,
          'deviceFingerprint': iosInfo.identifierForVendor ?? 'unknown',
          'deviceBrand': 'Apple',
          'deviceId': iosInfo.identifierForVendor ?? 'unknown',
          'deviceName': iosInfo.name,
          'deviceManufacturer': 'Apple',
          'deviceProduct': iosInfo.systemName,
          'deviceSerialNumber': iosInfo.identifierForVendor ?? 'unknown',
        };
      }

      // Fallback for other platforms
      final deviceInfo = await _deviceInfo.deviceInfo;
      return {
        'deviceModel': deviceInfo.toMap()['model'] ?? 'unknown',
        'deviceFingerprint': deviceInfo.toMap()['fingerprint'] ?? 'unknown',
        'deviceBrand': deviceInfo.toMap()['brand'] ?? 'unknown',
        'deviceId': deviceInfo.toMap()['id'] ?? 'unknown',
        'deviceName': deviceInfo.toMap()['name'] ?? 'unknown',
        'deviceManufacturer': deviceInfo.toMap()['manufacturer'] ?? 'unknown',
        'deviceProduct': deviceInfo.toMap()['product'] ?? 'unknown',
        'deviceSerialNumber': deviceInfo.toMap()['serialNumber'] ?? 'unknown',
      };
    } catch (e) {
      // Fallback with basic info if device info fails
      return {
        'deviceModel': Platform.operatingSystem,
        'deviceFingerprint': Platform.operatingSystemVersion,
        'deviceBrand': Platform.localHostname,
        'deviceId': Platform.numberOfProcessors.toString(),
        'deviceName': Platform.localHostname,
        'deviceManufacturer': Platform.operatingSystem,
        'deviceProduct': Platform.operatingSystem,
        'deviceSerialNumber': DateTime.now().millisecondsSinceEpoch.toString(),
      };
    }
  }
}
