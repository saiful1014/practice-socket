import 'package:flutter/foundation.dart';
import 'package:socket_project/domain/entities/message.dart';
import 'package:socket_project/domain/repositories/chat_repository.dart';

class ChatProvider with ChangeNotifier {
  final ChatRepository _repository;
  final List<Message> _messages = [];
  bool _isConnected = false;

  ChatProvider(this._repository) {
    _init();
  }

  List<Message> get messages => List.unmodifiable(_messages);
  bool get isConnected => _isConnected;
  String? get socketId => _repository.socketId;

  void _init() {
    // Listen to connection status
    _repository.connectionStatus.listen((status) {
      _isConnected = status;
      notifyListeners();
    });

    // Listen to incoming messages
    _repository.messages.listen((message) {
      _messages.add(message);
      notifyListeners();
    });

    // Connect to server
    _repository.connect();
  }

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;
    _repository.sendMessage(text);
  }

  @override
  void dispose() {
    _repository.disconnect();
    super.dispose();
  }
}
