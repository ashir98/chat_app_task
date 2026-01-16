import 'dart:async';
import 'package:flutter/material.dart';
import '../models/message_model.dart';
import '../providers/chat_provider.dart';

class ChatController {
  final ChatProvider provider;

  ChatController(this.provider);

  
  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    final newMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      timestamp: DateTime.now(),
      type: MessageType.sender,
      status: MessageStatus.sending,
    );

    provider.addMessage(newMessage);
    _simulateMessageDelivery(newMessage);
    _simulateBotReply();
  }

  
  void _simulateMessageDelivery(MessageModel message) {
    
    Future.delayed(const Duration(seconds: 1), () {
      provider.updateMessageStatus(message.id, MessageStatus.sent);
    });
  }

  
  void _simulateBotReply() {
    provider.setBotTyping(true);
    
    Future.delayed(const Duration(seconds: 2), () {
      provider.setBotTyping(false);
      
      final botMessage = MessageModel(
        id: 'bot_${DateTime.now().millisecondsSinceEpoch}',
        text: BotResponses.getRandomResponse(),
        timestamp: DateTime.now(),
        type: MessageType.receiver,
        status: MessageStatus.read,
      );
      
      provider.addMessage(botMessage);
      
      
      provider.markLastSenderMessageAsRead();
    });
  }

  
  void toggleMessageSelection(String messageId) {
    provider.toggleMessageSelection(messageId);
  }

  
  void deleteSelectedMessages() {
    provider.deleteSelectedMessages();
  }

  
  void clearSelections() {
    provider.clearSelections();
  }

  
  bool get hasSelectedMessages => provider.selectedMessages.isNotEmpty;
}