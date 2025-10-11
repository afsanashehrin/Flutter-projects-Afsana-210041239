import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

/// A simple streaming client for Ollama's /api/generate endpoint.
class OllamaService {
  final String baseUrl;

  OllamaService({this.baseUrl = 'http://127.0.0.1:11434'});

  /// Sends a generate request and returns a stream of text chunks.
  Stream<String> generateStream({
    required String model,
    required String prompt,
  }) async* {
    final uri = Uri.parse('$baseUrl/api/generate');
    final client = http.Client();
    
    try {
      final request = http.Request('POST', uri);
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode({
        'model': model,
        'prompt': prompt,
        'stream': true,
      });

      final streamedResponse = await client.send(request);

      // Listen to the byte stream, decode line by line
      await for (final chunk in streamedResponse.stream.transform(utf8.decoder).transform(const LineSplitter())) {
        if (chunk.trim().isEmpty) continue;
        
        try {
          final json = jsonDecode(chunk);
          
          // Ollama returns {"response": "text"} for each chunk
          if (json['response'] != null) {
            final text = json['response'].toString();
            if (text.isNotEmpty) {
              yield text;
            }
          }
          
          // Check if done
          if (json['done'] == true) {
            break;
          }
        } catch (e) {
          print('Error parsing JSON chunk: $e');
          // Skip malformed chunks
        }
      }
    } finally {
      client.close();
    }
  }

  /// Non-streaming simple generate
  Future<String> generate({
    required String model,
    required String prompt,
  }) async {
    final uri = Uri.parse('$baseUrl/api/generate');
    final res = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'model': model,
        'prompt': prompt,
        'stream': false,
      }),
    );

    if (res.statusCode == 200) {
      final jsonObj = jsonDecode(res.body);
      return jsonObj['response']?.toString() ?? '';
    } else {
      throw Exception('Ollama failed: ${res.statusCode} ${res.body}');
    }
  }
}