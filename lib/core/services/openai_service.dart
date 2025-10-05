import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class OpenAiService {
  static const String _baseUrl = ApiConfig.openAiBaseUrl;
  static const String _apiKey = ApiConfig.openAiApiKey;

  static Future<String> generateResponse({
    required String userMessage,
    String? systemPrompt,
    String? context,
  }) async {
    try {
      final messages = <Map<String, String>>[];
      
      if (systemPrompt != null) {
        messages.add({
          'role': 'system',
          'content': systemPrompt,
        });
      }
      
      if (context != null) {
        messages.add({
          'role': 'system',
          'content': context,
        });
      }
      
      messages.add({
        'role': 'user',
        'content': userMessage,
      });

      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-4o-mini',
          'messages': messages,
          'temperature': 0.7,
          'max_tokens': 500,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'] ?? 'No response generated';
      } else {
        throw Exception('Failed to generate response: ${response.statusCode}');
      }
    } catch (e) {
      return 'Sorry, I encountered an error processing your request. Please try again later. Error: $e';
    }
  }

  static Future<String> generateFarmingAdvice({
    required String userMessage,
    String? territoryContext,
  }) async {
    const systemPrompt = '''You are an expert agricultural AI assistant for FarmPlanet, a smart farming platform. You help farmers with:
- Crop health analysis using NDVI satellite data
- Irrigation and water management recommendations
- Planting schedules and crop rotation advice
- Pest and disease detection
- Weather impact analysis and K-Index monitoring
- Harvest predictions and yield optimization
- Fertilizer and nutrient management

Always provide practical, actionable advice. Use emojis and formatting to make responses engaging and easy to read. Base your answers on real agricultural science and NASA satellite data principles.''';

    return generateResponse(
      userMessage: userMessage,
      systemPrompt: systemPrompt,
      context: territoryContext,
    );
  }
}
