import 'package:flutter/material.dart';
import 'package:chat_bubbles/chat_bubbles.dart';
import '../../models/message_model.dart';

class MessageBubble extends StatelessWidget {
  final MessageModel message;
  final bool showDateHeader;
  final VoidCallback? onLongPress;
  final bool isSelected;

  const MessageBubble({
    Key? key,
    required this.message,
    this.showDateHeader = false,
    this.onLongPress,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    
    
    
    final isSender = message.type == MessageType.sender; 

    return Column(
      children: [
        if (showDateHeader) _buildDateHeader(),
        GestureDetector(
          onLongPress: onLongPress,
          child: Container(
            
            decoration: isSelected
                ? BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  )
                : null,
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: Row(
              mainAxisAlignment:
                  isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end, 
              children: [
                
                if (!isSender) ...[
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.smart_toy, size: 18, color: Colors.white),
                  ),
                  const SizedBox(width: 4),
                ],

                
                Flexible(
                  child: BubbleSpecialThree(
                    text: message.text,
                    color: isSender
                        ? const Color(0xFF1B97F3)
                        : const Color(0xFFE8E8EE),
                    tail: true,
                    isSender: isSender,
                    textStyle: TextStyle(
                      color: isSender ? Colors.white : Colors.black,
                      fontSize: 16,
                    ),
                    
                    
                    sent: isSender && message.status != MessageStatus.sending,
                    seen: isSender && message.status == MessageStatus.read,
                    delivered: isSender && message.status != MessageStatus.sending,
                  ),
                ),

                
                if (isSender) ...[
                  const SizedBox(width: 4),
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person, size: 18, color: Colors.white),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateHeader() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(
      message.timestamp.year,
      message.timestamp.month,
      message.timestamp.day,
    );

    String headerText;
    if (messageDate == today) {
      headerText = 'Today';
    } else if (messageDate == today.subtract(const Duration(days: 1))) {
      headerText = 'Yesterday';
    } else {
      headerText =
          '${message.timestamp.day}/${message.timestamp.month}/${message.timestamp.year}';
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            headerText,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }
}