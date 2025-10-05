# FarmPlanet Mobile App

FarmPlanet is a mobile application for smart farming that helps farmers monitor their fields, get weather forecasts, and use an AI assistant for decision-making.

## Features

### 🌾 Dashboard (Main Page)
- Field monitoring and farm statistics
- Display of total area, active fields and crops
- Irrigation status
- Temperature charts and trends
- Field management (add, edit, delete)

### 🤖 AI Chat (AI Assistant)
- Intelligent farming assistant
- Personalized recommendations based on field data
- Contextual help for selected field
- Irrigation, crop health, and harvest timing recommendations

### 🔔 Notifications
- Real-time cosmic weather notifications
- Geomagnetic storms and solar flares
- Farm plans and tasks
- System notifications

### 👤 Profile
- Personal information management
- Notification settings
- Farm statistics
- Account management

## Technologies

- **Flutter 3.6.0+** - Cross-platform development
- **Provider & Riverpod** - State management
- **Go Router** - Navigation
- **Material Design 3** - Modern UI
- **Glass Morphism** - Glass effect styling
- **FL Chart** - Charts and data visualization

## Design

The app uses a dark theme with green accents, inspired by farming and nature themes:

- **Main colors**: Dark green background with bright green accents
- **Glass Morphism**: Semi-transparent cards with blur effects
- **Gradients**: Smooth color transitions for a modern look
- **Animations**: Smooth transitions and hover effects

## Setup Instructions

### 1. Prerequisites
- Flutter 3.6.0 or higher
- Dart SDK
- Git

### 2. Clone the repository
```bash
git clone https://github.com/Iluxa-sensei/FarmPlanet-App.git
cd FarmPlanet-App/farm_planet_app
```

### 3. Install dependencies
```bash
flutter pub get
```

### 4. Configure API Keys

Edit `lib/core/config/api_config.dart` and replace the placeholder values with your actual API keys:

```dart
class ApiConfig {
  // Replace with your actual OpenAI API key
  static const String openAiApiKey = 'your_openai_api_key_here';
  
  // Replace with your actual OpenWeather API key
  static const String openWeatherApiKey = 'your_openweather_api_key_here';
  
  // Replace with your actual Supabase configuration
  static const String supabaseUrl = 'your_supabase_url_here';
  static const String supabaseAnonKey = 'your_supabase_anon_key_here';
}
```

### 5. Get API Keys

- **OpenAI API**: Get your key from [OpenAI Platform](https://platform.openai.com/api-keys)
- **OpenWeather API**: Get your key from [OpenWeatherMap](https://openweathermap.org/api)
- **Supabase**: Set up a project at [Supabase](https://supabase.com)

### 6. Run the application
```bash
flutter run
```

## Demo Credentials

For testing purposes, use these credentials:
- **Email**: `demo@farmplanet.com`
- **Password**: `demo123`

## Project Structure

```
lib/
├── core/
│   ├── config/          # API configuration
│   ├── providers/       # State management
│   ├── router/          # Navigation setup
│   ├── services/        # API services
│   └── theme/           # App theming
├── screens/
│   ├── auth/           # Authentication screens
│   ├── ai_chat/        # AI chat interface
│   ├── dashboard/      # Main dashboard
│   ├── notifications/  # Notifications screen
│   └── profile/        # User profile
└── widgets/            # Reusable UI components
```

## Main Features

### Farm Monitoring
- Add and manage fields
- Track crop status
- Plan irrigation
- Monitor weather conditions

### AI Assistant
- Field data analysis
- Crop care recommendations
- Yield forecasts
- Optimization tips

### Notifications
- Cosmic weather and geomagnetic activity
- Farm plans and tasks
- System alerts
- Personalized recommendations

## Future Improvements

- Integration with real weather APIs
- Connection to satellite data
- Analytics and reporting system
- Social features for farmers
- IoT device integration

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is created for educational purposes.

## Support

For questions and suggestions, create Issues in the repository.