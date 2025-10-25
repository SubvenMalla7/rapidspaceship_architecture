/// RapidShip Architecture - Main Entry Point
/// This file initializes the RapidShip architecture and loads the appropriate app
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app_config.dart';
import 'core/feature_manager.dart';
import 'apps/app1/pages/home_page.dart' as app1;
import 'apps/app2/pages/home_page.dart' as app2;
import 'apps/app3/pages/home_page.dart' as app3;



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize features
  await FeatureManager.initializeFeatures();
  
  runApp(
    const ProviderScope(
      child: RapidShipApp(),
    ),
  );
}

/// Main RapidShip application
class RapidShipApp extends StatelessWidget {
  const RapidShipApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    final appInfo = AppConfig.getAppInfo();
    
    return MaterialApp(
      title: appInfo.name,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(appInfo.primaryColor),
        ),
        useMaterial3: true,
      ),
      home: _getAppHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
  
  /// Get the appropriate home page based on active app
  Widget _getAppHomePage() {
    final activeApp = AppConfig.activeApp;
    
    switch (activeApp) {
      case 'app1':
        return const app1.PhotoAIHomePage();
      case 'app2':
        return const app2.VideoAIHomePage();
      case 'app3':
        return const app3.AICreatorHomePage();
      default:
        return const _DefaultHomePage();
    }
  }
}

/// Default home page for unknown apps
class _DefaultHomePage extends StatelessWidget {
  const _DefaultHomePage();
  
  @override
  Widget build(BuildContext context) {
    final appInfo = AppConfig.getAppInfo();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(appInfo.name),
        backgroundColor: Color(appInfo.primaryColor),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.apps,
              size: 64,
              color: Color(appInfo.primaryColor),
            ),
            const SizedBox(height: 16),
            Text(
              'Welcome to ${appInfo.name}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              appInfo.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Available Features:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: appInfo.features.map((feature) {
                return Chip(
                  label: Text(feature.replaceAll('_', ' ').toUpperCase()),
                  backgroundColor: Color(appInfo.primaryColor).withOpacity(0.1),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
