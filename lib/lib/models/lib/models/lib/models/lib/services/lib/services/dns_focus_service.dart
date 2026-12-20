import 'package:flutter/services.dart';

class DnsFocusService {
  static const MethodChannel _channel = MethodChannel('com.saiyanlock.app/dns');

  Future<bool> openPrivateDnsSettings() async {
    try {
      final result = await _channel.invokeMethod<bool>('openPrivateDnsSettings');
      return result ?? false;
    } catch (_) {
      return false;
    }
  }
}
