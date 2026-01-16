import 'dart:math';

enum MessageStatus { sending, sent, read }
enum MessageType { sender, receiver }

class MessageModel {
  final String id;
  final String text;
  final DateTime timestamp;
  final MessageType type;
  MessageStatus status;
  bool isSelected;

  MessageModel({
    required this.id,
    required this.text,
    required this.timestamp,
    required this.type,
    this.status = MessageStatus.sending,
    this.isSelected = false,
  });

  MessageModel copyWith({
    String? id,
    String? text,
    DateTime? timestamp,
    MessageType? type,
    MessageStatus? status,
    bool? isSelected,
  }) {
    return MessageModel(
      id: id ?? this.id,
      text: text ?? this.text,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      status: status ?? this.status,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}


class BotResponses {
  static final List<String> responses = [
    "Hello there! How can I assist you today?",
    "That's interesting, tell me more about it.",
    "I understand. Please continue.",
    "I'm here to help with your queries.",
    "Could you elaborate on that point?",
    "Thank you for sharing that information.",
    "I see. What would you like to know next?",
    "That makes sense. Is there anything else?",
    "I'm processing your request...",
    "Let me think about that for a moment.",
  ];

  static String getRandomResponse() {
    final random = Random();
    return responses[random.nextInt(responses.length)];
  }
}