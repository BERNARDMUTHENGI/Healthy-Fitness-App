import 'package:flutter/material.dart';
import 'components/chat_placeholder.dart';

class CoachView extends StatelessWidget {
  const CoachView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(child: ChatPlaceholder()),
    );
  }
}
