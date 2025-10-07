import 'dart:io';

class ServerConstant {
  static String serverURL = Platform.isAndroid
      ? 'http://192.168.16.103:8000'
      : 'http://127.0.0.1:800';
}
