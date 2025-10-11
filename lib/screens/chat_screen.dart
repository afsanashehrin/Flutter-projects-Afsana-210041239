import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';
import '../models/chat_message.dart';
import '../models/chat_session.dart'; 

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  
  // Track current session to detect changes
  String? _currentSessionId;

  @override
  void initState() {
    super.initState();
    
    // Ensure we have a current session when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chatProvider = Provider.of<ChatProvider>(context, listen: false);
      if (chatProvider.currentSession == null) {
        chatProvider.createNewSession();
      } else {
        _currentSessionId = chatProvider.currentSession!.id;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = Provider.of<ChatProvider>(context);

    // Check if session changed and trigger animations
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentSessionId = chatProvider.currentSession?.id;
      if (currentSessionId != null && currentSessionId != _currentSessionId) {
        _currentSessionId = currentSessionId;
        // Force rebuild to trigger animations
        setState(() {});
      }
    });

    // Auto-scroll to bottom when new messages arrive
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat with Ollama'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report),
            onPressed: () {
              print('=== DEBUG INFO ===');
              print('Sessions: ${chatProvider.sessions.length}');
              print('Current Session: ${chatProvider.currentSession?.title}');
              print('Messages: ${chatProvider.messages.length}');
              print('Is Typing: ${chatProvider.isTyping}');
            },
          ),
        ],
      ),
      drawer: _buildDrawer(chatProvider),
      body: Column(
        children: [
          // Chat Messages
          Expanded(
            child: chatProvider.messages.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Start a conversation!',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : _AnimatedMessageList(
                    key: ValueKey(chatProvider.currentSession?.id), // NEW: Key changes trigger rebuild
                    messages: chatProvider.messages,
                    scrollController: _scrollController,
                  ),
          ),

          // Typing indicator
          if (chatProvider.isTyping)
            const Padding(
              padding: EdgeInsets.only(left: 16, bottom: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Text(
                      'Ollama is typing',
                      style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
                    ),
                    SizedBox(width: 8),
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ],
                ),
              ),
            ),

          // Message Input
          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: Colors.grey.shade100,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(chatProvider),
                      decoration: const InputDecoration(
                        hintText: 'Ask something...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          borderSide: BorderSide.none,
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: () => _sendMessage(chatProvider),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(ChatProvider chatProvider) {
    return Drawer(
      child: Column(
        children: [
          // Drawer Header with slide animation
          _SlideInWidget(
            delay: 0,
            child: const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Chat History',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Manage your conversations',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          
          // New Chat Button with slide animation
          _SlideInWidget(
            delay: 100,
            child: ListTile(
              title: const Text('New Chat'),
              leading: const Icon(Icons.add),
              onTap: () {
                chatProvider.createNewSession();
                Navigator.pop(context);
              },
            ),
          ),
          
          const Divider(),
          
          // Chat Sessions List with Animation
          Expanded(
            child: Consumer<ChatProvider>(
              builder: (context, provider, child) {
                if (provider.sessions.isEmpty) {
                  return _SlideInWidget(
                    delay: 200,
                    child: const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text(
                          'No chat history\nStart a new conversation!',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  );
                }
                
                return AnimatedList(
                  key: _listKey,
                  initialItemCount: provider.sessions.length,
                  itemBuilder: (context, index, animation) {
                    final session = provider.sessions[index];
                    final isCurrent = provider.currentSession?.id == session.id;
                    
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(-1, 0),
                        end: Offset.zero,
                      ).animate(CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOut,
                      )),
                      child: FadeTransition(
                        opacity: animation,
                        child: _buildSessionTile(provider, session, isCurrent),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          
          const Divider(),
          
          // Clear All Button with slide animation
          _SlideInWidget(
            delay: 300,
            child: ListTile(
              title: const Text('Clear All History', style: TextStyle(color: Colors.red)),
              leading: const Icon(Icons.delete_forever, color: Colors.red),
              onTap: () => _confirmClearAll(context, chatProvider),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSessionTile(ChatProvider provider, ChatSession session, bool isCurrent) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        title: Text(
          session.title,
          style: TextStyle(
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
            color: isCurrent ? Colors.blue : Colors.black,
          ),
        ),
        subtitle: Text(
          'Last updated: ${_formatTime(session.updatedAt)}',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, size: 18),
          onPressed: () => _confirmDeleteSession(context, provider, session.id),
        ),
        tileColor: isCurrent ? Colors.blue.withOpacity(0.1) : null,
        onTap: () {
          provider.loadSession(session.id);
          Navigator.pop(context);
        },
      ),
    );
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _confirmDeleteSession(BuildContext context, ChatProvider provider, String sessionId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Chat?'),
        content: const Text('This chat will be permanently deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final index = provider.sessions.indexWhere((s) => s.id == sessionId);
              provider.deleteSession(sessionId);
              if (index != -1) {
                _listKey.currentState?.removeItem(
                  index,
                  (context, animation) => SizeTransition(
                    sizeFactor: animation,
                    child: _buildSessionTile(provider, provider.sessions[index], false),
                  ),
                  duration: const Duration(milliseconds: 300),
                );
              }
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _confirmClearAll(BuildContext context, ChatProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All History?'),
        content: const Text('All your chat history will be permanently deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final itemCount = provider.sessions.length;
              provider.clearAllChats();
              for (var i = itemCount - 1; i >= 0; i--) {
                _listKey.currentState?.removeItem(
                  i,
                  (context, animation) => SizeTransition(
                    sizeFactor: animation,
                    child: Container(
                      color: Colors.red.withOpacity(0.1),
                      child: ListTile(
                        title: Text('Deleting...', style: TextStyle(color: Colors.red)),
                      ),
                    ),
                  ),
                  duration: const Duration(milliseconds: 200),
                );
              }
              Navigator.pop(context);
            },
            child: const Text('Clear All', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _sendMessage(ChatProvider provider) {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    
    provider.sendUserMessage(text);
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

// Animated message list that handles slide animations properly
class _AnimatedMessageList extends StatefulWidget {
  final List<ChatMessage> messages;
  final ScrollController scrollController;

  const _AnimatedMessageList({
    Key? key,
    required this.messages,
    required this.scrollController,
  }) : super(key: key);

  @override
  State<_AnimatedMessageList> createState() => _AnimatedMessageListState();
}

class _AnimatedMessageListState extends State<_AnimatedMessageList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: widget.messages.length,
      itemBuilder: (context, index) {
        final message = widget.messages[index];
        final isUser = message.sender == Sender.user;
        
        return _SlideInMessageBubble(
          key: ValueKey('${message.id}_${DateTime.now().millisecondsSinceEpoch}'), // NEW: Unique key for each rebuild
          message: message,
          isUser: isUser,
          index: index,
        );
      },
    );
  }
}

// Simplified slide animation for messages
class _SlideInMessageBubble extends StatefulWidget {
  final ChatMessage message;
  final bool isUser;
  final int index;

  const _SlideInMessageBubble({
    Key? key,
    required this.message,
    required this.isUser,
    required this.index,
  }) : super(key: key);

  @override
  State<_SlideInMessageBubble> createState() => _SlideInMessageBubbleState();
}

class _SlideInMessageBubbleState extends State<_SlideInMessageBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: Offset(widget.isUser ? 1.0 : -1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));
    
    // Start animation with staggered delay based on index
    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: _buildMessageBubble(),
      ),
    );
  }

  Widget _buildMessageBubble() {
    return Align(
      alignment: widget.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.85,
        ),
        decoration: BoxDecoration(
          color: widget.isUser ? Colors.blue[500] : Colors.grey[200],
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: widget.isUser ? const Radius.circular(20) : const Radius.circular(4),
            bottomRight: widget.isUser ? const Radius.circular(4) : const Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          widget.message.text,
          style: TextStyle(
            fontSize: 16,
            color: widget.isUser ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}

// Slide animation for drawer items
class _SlideInWidget extends StatefulWidget {
  final Widget child;
  final int delay;

  const _SlideInWidget({
    required this.child,
    required this.delay,
  });

  @override
  State<_SlideInWidget> createState() => _SlideInWidgetState();
}

class _SlideInWidgetState extends State<_SlideInWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
    
    // Start animation with delay
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: widget.child,
    );
  }
}