import 'package:flutter/foundation.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

/// Reads the time zone of this device.
class DeviceTimeZoneService {
  const DeviceTimeZoneService();

  /// The IANA time zone of this device, "Europe/Paris", or null when the device does not tell it.
  Future<String?> readTimeZone() async {
    try {
      final timeZone = await FlutterTimezone.getLocalTimezone();
      return timeZone.identifier;
    } catch (error) {
      debugPrint('DeviceTimeZoneService: reading the time zone failed: $error');
      return null;
    }
  }
}
