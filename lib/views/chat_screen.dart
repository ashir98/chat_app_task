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
  bool _isSelecting = false;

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
    final provider = Provider.of<ChatProvider>(context);
    _controller = ChatController(provider);

    if (_isSelecting && !_controller.hasSelectedMessages) {
      _isSelecting = false;
    }

    return Scaffold(
      appBar: _isSelecting
          ? SelectionAppBar(
              selectedCount: provider.selectedCount,
              onDelete: () {
                _controller.deleteSelectedMessages();
                setState(() => _isSelecting = false);
              },
              onCancel: () {
                _controller.clearSelections();
                setState(() => _isSelecting = false);
              },
            )
          : AppBar(
              title: const Text('Chat App'),
              centerTitle: true,
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<ChatProvider>(
              builder: (context, provider, child) {
                
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _scrollToBottom();
                });

                return ListView.builder(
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
                        if (_controller.hasSelectedMessages) {
                          setState(() => _isSelecting = true);
                        }
                      },
                      isSelected: provider.isMessageSelected(message.id),
                    );
                  },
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
              if (_isSelecting)
                IconButton(
                  icon: const Icon(Icons.clear_all),
                  onPressed: () {
                    _controller.clearSelections();
                    setState(() => _isSelecting = false);
                  },
                ),
            ],
          ),
        ],
      ),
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