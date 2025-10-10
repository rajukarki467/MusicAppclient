import 'dart:io';

class ServerConstant {
  static String serverURL = Platform.isAndroid
      ? 'http://192.168.16.100:8000'
      : 'http://127.0.0.1:8000';
}
