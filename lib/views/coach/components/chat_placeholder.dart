import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'chat_message_bubble.dart';
import 'chat_input_bar.dart';
import 'chat_view_model.dart';

class ChatPlaceholder extends StatelessWidget {
  const ChatPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ChatViewModel>();

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: viewModel.messages.length,
            itemBuilder: (context, index) {
              final msg = viewModel.messages[index];
              return ChatMessageBubble(
                message: msg.text,
                isUser: msg.isUser,
              );
            },
          ),
        ),
        ChatInputBar(
          onSend: (text) => viewModel.sendMessage(text),
        ),
      ],
    );
  }
}
