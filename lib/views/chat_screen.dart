import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chat_bubbles/chat_bubbles.dart';
import '../controllers/chat_controller.dart';
import '../providers/chat_provider.dart';
import 'widgets/message_bubble.dart';
import 'widgets/bot_typing_indicator.dart';
import 'widgets/selection_app_bar.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late ChatController _controller;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _textController = TextEditingController();
  
  

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ChatProvider>(
      builder: (context, provider, child) {
        _controller = ChatController(provider);

        return Scaffold(
          appBar: provider.selectedCount > 0
              ? SelectionAppBar(
                  selectedCount: provider.selectedCount,
                  onDelete: () {
                    _controller.deleteSelectedMessages();
                  },
                  onCancel: () {
                    _controller.clearSelections();
                  },
                )
              : AppBar(
                  title: const Text('Chat Demo'),
                  centerTitle: true,
                ),
          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  reverse: false,
                  padding: const EdgeInsets.all(8.0),
                  itemCount: provider.messages.length +
                      (provider.isBotTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    
                    if (provider.isBotTyping &&
                        index == provider.messages.length) {
                      return const BotTypingIndicator();
                    }

                    final message = provider.messages[index];
                    final previousMessage = index > 0
                        ? provider.messages[index - 1]
                        : null;

                    
                    final showDateHeader = previousMessage == null ||
                        !_isSameDay(
                            message.timestamp, previousMessage.timestamp);

                    return MessageBubble(
                      message: message,
                      showDateHeader: showDateHeader,
                      onLongPress: () {
                        _controller.toggleMessageSelection(message.id);
                      },
                      isSelected: provider.isMessageSelected(message.id),
                    );
                  },
                ),
              ),
              MessageBar(
                onSend: (text) {
                  if (text.trim().isNotEmpty) {
                    _controller.sendMessage(text);
                    _textController.clear();
                  }
                },
                actions: [
                  
                  if (provider.selectedCount > 0)
                    IconButton(
                      icon: const Icon(Icons.clear_all),
                      onPressed: () {
                        _controller.clearSelections();
                      },
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _textController.dispose();
    super.dispose();
  }
}