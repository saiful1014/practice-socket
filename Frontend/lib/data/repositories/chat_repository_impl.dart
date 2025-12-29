import 'package:socket_project/data/datasources/socket_remote_datasource.dart';
import 'package:socket_project/domain/entities/message.dart';
import 'package:socket_project/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final SocketRemoteDataSource _dataSource;

  ChatRepositoryImpl(this._dataSource);

  @override
  Future<void> connect() => _dataSource.connect();

  @override
  void disconnect() => _dataSource.disconnect();

  @override
  void sendMessage(String text) => _dataSource.sendMessage(text);

  @override
  Stream<Message> get messages =>
      _dataSource.messages.map((model) => model.toEntity());

  @override
  Stream<bool> get connectionStatus => _dataSource.connectionStatus;

  @override
  String? get socketId => _dataSource.socketId;
}
