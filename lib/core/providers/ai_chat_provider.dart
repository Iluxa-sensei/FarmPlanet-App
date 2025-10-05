import 'package:flutter/foundation.dart';
import '../services/openai_service.dart';

class ChatMessage {
  final String id;
  final String content;
  final DateTime timestamp;
  final bool isUser;
  final String? territoryId;

  ChatMessage({
    required this.id,
    required this.content,
    required this.timestamp,
    required this.isUser,
    this.territoryId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'isUser': isUser,
      'territoryId': territoryId,
    };
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'],
      content: json['content'],
      timestamp: DateTime.parse(json['timestamp']),
      isUser: json['isUser'],
      territoryId: json['territoryId'],
    );
  }
}

class AiChatProvider extends ChangeNotifier {
  final List<ChatMessage> _messages = [];
  String? _selectedTerritoryId;
  bool _isLoading = false;

  List<ChatMessage> get messages => _messages;
  String? get selectedTerritoryId => _selectedTerritoryId;
  bool get isLoading => _isLoading;

  AiChatProvider() {
    _initializeChat();
  }

  void _initializeChat() {
    _messages.add(ChatMessage(
      id: '1',
      content: 'Hello! I\'m your FarmPlanet AI Assistant. I can help you with farming questions, analyze your field data, provide crop recommendations, and assist with irrigation planning. How can I help you today?',
      timestamp: DateTime.now(),
      isUser: false,
    ));
  }

  void setSelectedTerritory(String? territoryId) {
    _selectedTerritoryId = territoryId;
    notifyListeners();
  }

  Future<void> sendMessage(String content) async {
    if (content.trim().isEmpty) return;

    // Add user message
    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content.trim(),
      timestamp: DateTime.now(),
      isUser: true,
      territoryId: _selectedTerritoryId,
    );

    _messages.add(userMessage);
    notifyListeners();

    // Generate AI response using OpenAI API
    _isLoading = true;
    notifyListeners();

    try {
      final response = await OpenAiService.generateFarmingAdvice(
        userMessage: content,
        territoryContext: _selectedTerritoryId != null 
          ? 'Farm territory ID: $_selectedTerritoryId'
          : null,
      );

      final aiMessage = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: response,
        timestamp: DateTime.now(),
        isUser: false,
        territoryId: _selectedTerritoryId,
      );

      _messages.add(aiMessage);
    } catch (e) {
      // Fallback to mock response if API fails
      final aiResponse = _generateAiResponse(content, _selectedTerritoryId);
      final aiMessage = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: aiResponse,
        timestamp: DateTime.now(),
        isUser: false,
        territoryId: _selectedTerritoryId,
      );

      _messages.add(aiMessage);
    }
    
    _isLoading = false;
    notifyListeners();
  }

  String _generateAiResponse(String userMessage, String? territoryId) {
    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('weather') || lowerMessage.contains('temperature')) {
      return '🌤️ Based on current conditions, I recommend monitoring soil moisture levels. The temperature is optimal for most crops, but keep an eye on humidity levels. Consider adjusting irrigation schedules based on the forecast.';
    } else if (lowerMessage.contains('irrigation') || lowerMessage.contains('water')) {
      return '💧 For optimal irrigation, I suggest:\n\n• Check soil moisture levels daily\n• Water early morning or late evening\n• Adjust frequency based on weather conditions\n• Monitor plant stress indicators\n\nWould you like specific recommendations for your crops?';
    } else if (lowerMessage.contains('crop') || lowerMessage.contains('plant')) {
      return '🌱 Here are some crop management tips:\n\n• Monitor growth stages regularly\n• Check for pest and disease signs\n• Ensure proper nutrient balance\n• Maintain optimal soil pH\n\nWhat specific crop are you working with?';
    } else if (lowerMessage.contains('harvest') || lowerMessage.contains('yield')) {
      return '📈 Harvest recommendations:\n\n• Monitor maturity indicators\n• Check weather conditions\n• Plan harvest timing carefully\n• Ensure proper storage conditions\n\nYour current fields show good progress!';
    } else if (lowerMessage.contains('problem') || lowerMessage.contains('issue')) {
      return '🔍 I can help diagnose farming issues. Please provide more details about:\n\n• Symptoms you\'re observing\n• Affected plants/areas\n• Recent changes in conditions\n• Photos if possible\n\nThis will help me give you targeted advice.';
    } else {
      return '🤖 I\'m here to help with all your farming needs! I can assist with:\n\n• Weather analysis and forecasting\n• Irrigation planning\n• Crop health monitoring\n• Harvest timing\n• Pest and disease identification\n• Soil management\n\nWhat would you like to know more about?';
    }
  }

  void clearChat() {
    _messages.clear();
    _initializeChat();
    notifyListeners();
  }

  void deleteMessage(String messageId) {
    _messages.removeWhere((message) => message.id == messageId);
    notifyListeners();
  }
}
