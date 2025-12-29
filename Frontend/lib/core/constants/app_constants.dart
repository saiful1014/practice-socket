import 'dart:io' show Platform;

class AppConstants {
  // Server URLs
  static String get serverUrl => Platform.isAndroid 
      ? 'http://10.0.2.2:3000'      // Android emulator
      : 'http://localhost:3000';     // iOS simulator
  
  // Socket.IO configuration
  static const List<String> transports = ['websocket'];
  static const bool autoConnect = false;
}
