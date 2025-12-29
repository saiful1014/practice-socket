import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/datasources/socket_remote_datasource.dart';
import 'data/repositories/chat_repository_impl.dart';
import 'presentation/providers/chat_provider.dart';
import 'presentation/pages/chat_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatProvider(
        ChatRepositoryImpl(
          SocketRemoteDataSource(),
        ),
      ),
      child: MaterialApp(
        title: 'Socket.IO Chat Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const ChatPage(),
      ),
    );
  }
}