import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socket_project/presentation/providers/chat_provider.dart';
import 'package:socket_project/presentation/widgets/chat_input.dart';
import 'package:socket_project/presentation/widgets/message_bubble.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-Time Chat'),
        actions: [
          Consumer<ChatProvider>(
            builder: (context, provider, _) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Center(
                  child: Row(
                    children: [
                      Icon(
                        provider.isConnected ? Icons.circle : Icons.circle_outlined,
                        color: provider.isConnected ? Colors.green : Colors.red,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        provider.isConnected ? 'Connected' : 'Disconnected',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Consumer<ChatProvider>(
                builder: (context, provider, _) {
                  if (provider.messages.isEmpty) {
                    return const Center(
                      child: Text(
                        'No messages yet.\nStart chatting!',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: provider.messages.length,
                    itemBuilder: (context, index) {
                      return MessageBubble(message: provider.messages[index]);
                    },
                  );
                },
              ),
            ),
            Consumer<ChatProvider>(
              builder: (context, provider, _) {
                return ChatInput(
                  onSendMessage: provider.sendMessage,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
