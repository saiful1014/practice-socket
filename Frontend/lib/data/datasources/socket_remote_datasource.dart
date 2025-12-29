import 'dart:async';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:socket_project/core/constants/app_constants.dart';
import 'package:socket_project/data/models/message_model.dart';

class SocketRemoteDataSource {
  late IO.Socket _socket;
  String? _mySocketId;
  
  final StreamController<MessageModel> _messageController = 
      StreamController<MessageModel>.broadcast();
  final StreamController<bool> _connectionController = 
      StreamController<bool>.broadcast();

  Stream<MessageModel> get messages => _messageController.stream;
  Stream<bool> get connectionStatus => _connectionController.stream;
  String? get socketId => _mySocketId;

  Future<void> connect() async {
    _socket = IO.io(
      AppConstants.serverUrl,
      IO.OptionBuilder()
          .setTransports(AppConstants.transports)
          .disableAutoConnect()
          .build(),
    );

    _socket.connect();

    _socket.onConnect((_) {
      _mySocketId = _socket.id;
      _connectionController.add(true);
      print('Connected! My ID: $_mySocketId');
    });

    _socket.on('chat_message', (data) {
      final message = MessageModel.fromJson(
        data as Map<String, dynamic>,
        _mySocketId,
      );
      _messageController.add(message);
    });

    _socket.onDisconnect((_) {
      _connectionController.add(false);
      print('Disconnected');
    });

    _socket.onConnectError((err) {
      _connectionController.add(false);
      print('Connect Error: $err');
    });
  }

  void disconnect() {
    _socket.disconnect();
    _socket.dispose();
  }

  void sendMessage(String text) {
    if (text.isNotEmpty) {
      _socket.emit('chat_message', text);
    }
  }

  void dispose() {
    _messageController.close();
    _connectionController.close();
    _socket.dispose();
  }
}
