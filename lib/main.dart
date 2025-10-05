import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/providers/app_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Supabase (for demo, we'll skip this)
  // await AuthService.initialize();
  
  runApp(
    const ProviderScope(
      child: FarmPlanetApp(),
    ),
  );
}

class FarmPlanetApp extends ConsumerWidget {
  const FarmPlanetApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MultiProvider(
      providers: AppProviders.providers,
      child: MaterialApp.router(
        title: 'FarmPlanet',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: router,
      ),
    );
  }
}