import 'package:flutter/foundation.dart';
import '../models/message_model.dart';

class ChatProvider extends ChangeNotifier {
  List<MessageModel> _messages = [];
  bool _isBotTyping = false;
  final List<String> _selectedMessages = [];

  List<MessageModel> get messages => _messages;
  bool get isBotTyping => _isBotTyping;
  List<String> get selectedMessages => _selectedMessages;
  int get selectedCount => _selectedMessages.length;

  
  ChatProvider() {
    _initializeMessages();
  }

  void _initializeMessages() {
    _messages = [
      MessageModel(
        id: '1',
        text: 'Hello!',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        type: MessageType.sender,
        status: MessageStatus.read,
      ),
      MessageModel(
        id: '2',
        text: 'Hi there! How can I help you?',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        type: MessageType.receiver,
        status: MessageStatus.read,
      ),
      MessageModel(
        id: '3',
        text: 'I need some information about your services.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        type: MessageType.sender,
        status: MessageStatus.read,
      ),
    ];
  }

  
  void addMessage(MessageModel message) {
    _messages.add(message);
    notifyListeners();
  }

  
  void updateMessageStatus(String messageId, MessageStatus status) {
    final index = _messages.indexWhere((msg) => msg.id == messageId);
    if (index != -1) {
      _messages[index] = _messages[index].copyWith(status: status);
      notifyListeners();
    }
  }

  
  void markLastSenderMessageAsRead() {
    for (int i = _messages.length - 1; i >= 0; i--) {
      if (_messages[i].type == MessageType.sender && 
          _messages[i].status != MessageStatus.read) {
        _messages[i] = _messages[i].copyWith(status: MessageStatus.read);
        notifyListeners();
        break;
      }
    }
  }

  
  void setBotTyping(bool typing) {
    _isBotTyping = typing;
    notifyListeners();
  }

  
  void toggleMessageSelection(String messageId) {
    if (_selectedMessages.contains(messageId)) {
      _selectedMessages.remove(messageId);
      _updateMessageSelection(messageId, false);
    } else {
      _selectedMessages.add(messageId);
      _updateMessageSelection(messageId, true);
    }
    notifyListeners();
  }

  void _updateMessageSelection(String messageId, bool isSelected) {
    final index = _messages.indexWhere((msg) => msg.id == messageId);
    if (index != -1) {
      _messages[index] = _messages[index].copyWith(isSelected: isSelected);
    }
  }

  
  void deleteSelectedMessages() {
    _messages.removeWhere((msg) => _selectedMessages.contains(msg.id));
    _selectedMessages.clear();
    notifyListeners();
  }

  
  void clearSelections() {
    for (final messageId in _selectedMessages) {
      _updateMessageSelection(messageId, false);
    }
    _selectedMessages.clear();
    notifyListeners();
  }

  
  bool isMessageSelected(String messageId) {
    return _selectedMessages.contains(messageId);
  }
}