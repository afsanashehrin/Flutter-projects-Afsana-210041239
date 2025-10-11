import 'dart:async';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/chat_message.dart';
import '../models/chat_session.dart';
import '../services/ollama_service.dart';
import '../services/db_service.dart';

class ChatProvider extends ChangeNotifier {
  final DbService _db = DbService();
  final OllamaService _ollama;
  
  List<ChatMessage> messages = [];
  List<ChatSession> sessions = [];
  ChatSession? currentSession;
  bool isTyping = false;

  ChatProvider(this._ollama);

  /// Initialize database and load stored data
  Future<void> init() async {
    await _db.init();
    sessions = await _db.getAllSessions();
    
    // Load the most recent session if exists
    if (sessions.isNotEmpty) {
      await loadSession(sessions.first.id);
    }
    
    notifyListeners();
  }

  /// Create a new chat session
  Future<void> createNewSession() async {
    final sessionId = const Uuid().v4();
    final session = ChatSession(
      id: sessionId,
      title: 'New Chat',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      conversationContext: '',
    );
    
    currentSession = session;
    messages.clear();
    
    await _db.addSession(session);
    sessions = await _db.getAllSessions();
    notifyListeners();
  }

  /// Load an existing session - FIXED VERSION
  Future<void> loadSession(String sessionId) async {
    try {
      // Find the session in our list
      final session = sessions.firstWhere((s) => s.id == sessionId);
      currentSession = session;
      
      // Load ALL messages for this session from database
      messages = await _db.getMessagesForSession(sessionId);
      
      print('=== LOADED SESSION ===');
      print('Session: ${session.title}');
      print('Messages loaded: ${messages.length}');
      print('User messages: ${messages.where((m) => m.sender == Sender.user).length}');
      print('Bot messages: ${messages.where((m) => m.sender == Sender.bot).length}');
      
      notifyListeners();
    } catch (e) {
      print('Error loading session: $e');
      // If session not found in list, try to load from database directly
      await _refreshSessionsFromDb();
      await loadSession(sessionId); // Retry
    }
  }

  /// Refresh sessions list from database
  Future<void> _refreshSessionsFromDb() async {
    sessions = await _db.getAllSessions();
    notifyListeners();
  }

  /// Delete a session
  Future<void> deleteSession(String sessionId) async {
    await _db.deleteSession(sessionId);
    sessions = await _db.getAllSessions();
    
    // If deleted current session, create new one
    if (currentSession?.id == sessionId) {
      await createNewSession();
    }
    
    notifyListeners();
  }

  /// Send user message and trigger bot response
  Future<void> sendUserMessage(String text) async {
    // Create new session if none exists
    if (currentSession == null) {
      await createNewSession();
    }

    final msgId = const Uuid().v4();
    final msg = ChatMessage(
      id: msgId,
      sessionId: currentSession!.id,
      sender: Sender.user,
      text: text,
      createdAt: DateTime.now(), // ADDED: Ensure timestamp
    );
    
    messages.add(msg);
    await _db.addMessage(msg);

    // Update session title with first message
    if (messages.where((m) => m.sender == Sender.user).length == 1) {
      final updatedSession = currentSession!.copyWith(
        title: text.length > 30 ? '${text.substring(0, 30)}...' : text,
        updatedAt: DateTime.now(),
      );
      currentSession = updatedSession;
      await _db.updateSession(updatedSession);
      sessions = await _db.getAllSessions();
    }

    notifyListeners();

    // Start bot reply with conversation context
    await _startBotReply(prompt: text);
  }

  /// Clears all chats from local DB and memory
  Future<void> clearAllChats() async {
    await _db.clearAll();
    messages.clear();
    sessions.clear();
    currentSession = null;
    await createNewSession();
    notifyListeners();
  }

  /// Extract conversation topic from messages
  String _extractConversationTopic() {
    if (messages.isEmpty) return '';
    
    final userMessages = messages.where((m) => m.sender == Sender.user).toList();
    if (userMessages.isEmpty) return '';
    
    final firstMessage = userMessages.first.text;
    
    if (firstMessage.toLowerCase().contains('flutter')) return 'Flutter Development';
    if (firstMessage.toLowerCase().contains('dart')) return 'Dart Programming';
    if (firstMessage.toLowerCase().contains('ollama')) return 'Ollama AI';
    if (firstMessage.toLowerCase().contains('python')) return 'Python Programming';
    
    final words = firstMessage.split(' ');
    if (words.length > 3) {
      return '${words.take(3).join(' ')}...';
    }
    
    return firstMessage;
  }

  /// Build conversation context with memory
  String _buildConversationContext() {
    if (messages.isEmpty) return '';
    
    final context = StringBuffer();
    
    final topic = _extractConversationTopic();
    if (topic.isNotEmpty) {
      context.writeln('Conversation Topic: $topic');
      context.writeln();
    }
    
    final recentMessages = messages.length > 10 
        ? messages.sublist(messages.length - 10)
        : messages;
    
    for (var msg in recentMessages) {
      if (msg.sender == Sender.user) {
        context.writeln('Human: ${msg.text}');
      } else {
        context.writeln('Assistant: ${msg.text}');
      }
    }
    
    context.writeln('Assistant:');
    
    return context.toString();
  }

  /// Internal: starts a bot reply stream
  /// Internal: starts a bot reply stream
Future<void> _startBotReply({required String prompt}) async {
  isTyping = true;
  notifyListeners();

  final botId = const Uuid().v4();
  final botMessage = ChatMessage(
    id: botId,
    sessionId: currentSession!.id,
    sender: Sender.bot,
    text: '',
    createdAt: DateTime.now(),
  );
  
  // Save the empty bot message immediately to DB
  await _db.addMessage(botMessage);
  messages.add(botMessage);
  notifyListeners();

  try {
    final conversationContext = _buildConversationContext();
    
    final stream = _ollama.generateStream(
      model: 'qwen:0.5b',
      prompt: conversationContext,
    );

    int chunkCount = 0;
    const maxChunks = 500;
    String previousText = '';
    int repeatCount = 0;

    await for (final chunk in stream) {
      chunkCount++;
      
      if (chunkCount > maxChunks) {
        print('Stopping: Max chunks reached');
        break;
      }

      final currentIndex = messages.indexWhere((m) => m.id == botId);
      if (currentIndex != -1) {
        final existing = messages[currentIndex].text;
        final newText = existing + chunk;
        
        if (newText.length > 50 && newText.endsWith(previousText) && previousText.isNotEmpty) {
          repeatCount++;
          if (repeatCount > 3) {
            print('Stopping: Repetition detected');
            break;
          }
        } else {
          repeatCount = 0;
        }
        
        previousText = newText.length > 20 ? newText.substring(newText.length - 20) : newText;
        
        messages[currentIndex] = ChatMessage(
          id: botId,
          sessionId: currentSession!.id,
          sender: Sender.bot,
          text: newText,
          createdAt: messages[currentIndex].createdAt,
        );
        
        notifyListeners();
      }
    }

    // Save final bot message to DB - this should now work with the fixed updateMessage
    final currentBotMsg = messages.firstWhere((m) => m.id == botId);
    await _db.updateMessage(currentBotMsg);

    // DEBUG: Verify the message was saved
    final dbMessages = await _db.getMessagesForSession(currentSession!.id);
    print('=== DEBUG: After bot reply ===');
    print('Messages in memory: ${messages.length}');
    print('Messages in DB: ${dbMessages.length}');
    print('Bot messages in DB: ${dbMessages.where((m) => m.sender == Sender.bot).length}');

    // Update session
    final updatedSession = currentSession!.copyWith(
      title: currentSession!.title,
      updatedAt: DateTime.now(),
      conversationContext: _extractConversationTopic(),
    );
    currentSession = updatedSession;
    await _db.updateSession(updatedSession);
    await _refreshSessionsFromDb();
    
  } catch (e) {
    print('Error in bot reply: $e');
    final errorMsg = ChatMessage(
      id: const Uuid().v4(),
      sessionId: currentSession!.id,
      sender: Sender.bot,
      text: '⚠️ Error: ${e.toString()}',
      createdAt: DateTime.now(),
    );
    messages.add(errorMsg);
    await _db.addMessage(errorMsg);
    notifyListeners();
  } finally {
    isTyping = false;
    notifyListeners();
  }
}
}