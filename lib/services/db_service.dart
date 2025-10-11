import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_message.dart';
import '../models/chat_session.dart';

class DbService {
  static const String _messagesKey = 'chat_messages';
  static const String _sessionsKey = 'chat_sessions';
  SharedPreferences? _prefs;

  /// Initialize the storage
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Ensure storage is initialized
  SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('Storage not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // ========== SESSIONS ==========

  /// Get all sessions
  Future<List<ChatSession>> getAllSessions() async {
    final jsonString = prefs.getString(_sessionsKey);
    if (jsonString == null) return [];

    final List<dynamic> jsonList = jsonDecode(jsonString);
    final sessions = jsonList.map((json) => ChatSession.fromJson(json)).toList();
    
    // Sort by updatedAt (most recent first)
    sessions.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return sessions;
  }

  /// Save all sessions
  Future<void> _saveSessions(List<ChatSession> sessions) async {
    final jsonList = sessions.map((s) => s.toJson()).toList();
    await prefs.setString(_sessionsKey, jsonEncode(jsonList));
  }

  /// Add a new session
  Future<void> addSession(ChatSession session) async {
    final sessions = await getAllSessions();
    sessions.add(session);
    await _saveSessions(sessions);
  }

  /// Update an existing session
  Future<void> updateSession(ChatSession session) async {
    final sessions = await getAllSessions();
    final index = sessions.indexWhere((s) => s.id == session.id);
    
    if (index != -1) {
      sessions[index] = session;
      await _saveSessions(sessions);
    }
  }

  /// Delete a session
  Future<void> deleteSession(String sessionId) async {
    final sessions = await getAllSessions();
    sessions.removeWhere((s) => s.id == sessionId);
    await _saveSessions(sessions);
    
    // Also delete all messages in this session
    final messages = await getAllMessages();
    messages.removeWhere((m) => m.sessionId == sessionId);
    await _saveMessages(messages);
  }

  // ========== MESSAGES ==========

  /// Get all messages
  Future<List<ChatMessage>> getAllMessages() async {
    final jsonString = prefs.getString(_messagesKey);
    if (jsonString == null) return [];

    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((json) => ChatMessage.fromJson(json)).toList();
  }

  /// Get messages for a specific session
  Future<List<ChatMessage>> getMessagesForSession(String sessionId) async {
    final allMessages = await getAllMessages();
    final sessionMessages = allMessages.where((m) => m.sessionId == sessionId).toList();
    
    // Sort by creation time
    sessionMessages.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return sessionMessages;
  }

  /// Save all messages
  Future<void> _saveMessages(List<ChatMessage> messages) async {
    final jsonList = messages.map((m) => m.toJson()).toList();
    await prefs.setString(_messagesKey, jsonEncode(jsonList));
  }

  /// Add a new message
  Future<void> addMessage(ChatMessage message) async {
    final messages = await getAllMessages();
    messages.add(message);
    await _saveMessages(messages);
  }

  /// Update an existing message - FIXED VERSION
  Future<void> updateMessage(ChatMessage message) async {
    final messages = await getAllMessages();
    final index = messages.indexWhere((m) => m.id == message.id);
    
    if (index != -1) {
      messages[index] = message;
      await _saveMessages(messages);
    } else {
      // If message not found, add it as a new message
      print('⚠️ Message not found for update, adding as new: ${message.id}');
      await addMessage(message);
    }
  }

  /// Clear all messages (keep sessions)
  Future<void> clearAllMessages() async {
    await prefs.remove(_messagesKey);
  }

  /// Clear everything
  Future<void> clearAll() async {
    await prefs.remove(_messagesKey);
    await prefs.remove(_sessionsKey);
  }
}