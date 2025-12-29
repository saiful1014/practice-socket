

import 'package:socket_project/domain/entities/message.dart';

abstract class ChatRepository {
  /// Connect to the chat server
  Future<void> connect();
  
  /// Disconnect from the chat server
  void disconnect();
  
  /// Send a message
  void sendMessage(String text);
  
  /// Stream of incoming messages
  Stream<Message> get messages;
  
  /// Stream of connection status
  Stream<bool> get connectionStatus;
  
  /// Get current socket ID
  String? get socketId;
}
