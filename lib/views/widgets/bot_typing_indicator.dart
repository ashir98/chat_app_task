import 'package:flutter/material.dart';
import 'package:chat_bubbles/chat_bubbles.dart';

class BotTypingIndicator extends StatelessWidget {
  const BotTypingIndicator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 8, right: 50, bottom: 8),
      child: BubbleSpecialThree(
        text: 'Bot is typing...',
        color: const Color(0xFFE8E8EE),
        tail: true,
        isSender: false,
        textStyle: const TextStyle(
          color: Colors.grey,
          fontSize: 16,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}