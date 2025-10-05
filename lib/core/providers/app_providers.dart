import 'package:provider/provider.dart';

import '../providers/farm_provider.dart';
import '../providers/weather_provider.dart';
import '../providers/ai_chat_provider.dart';
import '../providers/notifications_provider.dart';
import '../providers/auth_provider.dart';

class AppProviders {
  static List<ChangeNotifierProvider> providers = [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => FarmProvider()),
    ChangeNotifierProvider(create: (_) => WeatherProvider()),
    ChangeNotifierProvider(create: (_) => AiChatProvider()),
    ChangeNotifierProvider(create: (_) => NotificationsProvider()),
  ];
}
