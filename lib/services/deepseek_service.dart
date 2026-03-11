import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';

class DeepSeekService {
  static const String _deepSeekEndpoint =
      'https://api.deepseek.com/chat/completions';
  static const String _geminiEndpoint =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

  Future<String> generateReply({
    required List<Map<String, String>> messages,
  }) async {
    final key = AppConfig.deepSeekApiKey.trim();
    if (key.isEmpty) {
      throw Exception('AI API key is missing.');
    }

    if (key.startsWith('sk-')) {
      return _generateDeepSeekReply(messages: messages, apiKey: key);
    }

    if (key.startsWith('AIza')) {
      return _generateGeminiReply(messages: messages, apiKey: key);
    }

    throw Exception('Unsupported API key format.');
  }

  Future<String> _generateDeepSeekReply({
    required List<Map<String, String>> messages,
    required String apiKey,
  }) async {
    final response = await http.post(
      Uri.parse(_deepSeekEndpoint),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: jsonEncode({
        'model': 'deepseek-chat',
        'messages': messages,
        'temperature': 0.7,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('DeepSeek request failed (${response.statusCode}).');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final choices = data['choices'] as List<dynamic>?;
    if (choices == null || choices.isEmpty) {
      throw Exception('DeepSeek returned no choices.');
    }

    final message = choices.first['message'] as Map<String, dynamic>?;
    final content = message?['content']?.toString().trim();
    if (content == null || content.isEmpty) {
      throw Exception('DeepSeek returned empty content.');
    }

    return content;
  }

  Future<String> _generateGeminiReply({
    required List<Map<String, String>> messages,
    required String apiKey,
  }) async {
    final contents = <Map<String, dynamic>>[];
    for (final msg in messages) {
      if (msg['role'] == 'system') continue;
      final role = msg['role'] == 'assistant' ? 'model' : 'user';
      contents.add({
        'role': role,
        'parts': [
          {'text': msg['content'] ?? ''},
        ],
      });
    }

    if (contents.isEmpty) {
      contents.add({
        'role': 'user',
        'parts': [
          {'text': 'Hello'},
        ],
      });
    }

    final response = await http.post(
      Uri.parse('$_geminiEndpoint?key=$apiKey'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': contents,
        'generationConfig': {
          'temperature': 0.7,
        },
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Gemini request failed (${response.statusCode}).');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final candidates = data['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) {
      throw Exception('Gemini returned no candidates.');
    }

    final content = candidates.first['content'] as Map<String, dynamic>?;
    final parts = content?['parts'] as List<dynamic>?;
    if (parts == null || parts.isEmpty) {
      throw Exception('Gemini returned empty content.');
    }

    final text = parts.first['text']?.toString().trim();
    if (text == null || text.isEmpty) {
      throw Exception('Gemini returned empty text.');
    }
    return text;
  }
}
