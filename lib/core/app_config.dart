/// Core app configuration for RapidShip architecture
/// This file manages which app and features are active
library;



/// App configuration that determines which app and features are active
class AppConfig {
  static const String _defaultApp = 'app1';
  
  /// Currently active app identifier
  static String get activeApp => _activeApp;
  static String _activeApp = _defaultApp;
  
  /// Set the active app (used during build optimization)
  static void setActiveApp(String appId) {
    _activeApp = appId;
  }
  
  /// Get app-specific configuration
  static AppInfo getAppInfo() {
    switch (_activeApp) {
      case 'app1':
        return AppInfo(
          id: 'app1',
          name: 'PhotoAI Pro',
          bundleId: 'com.rapidship.photoai',
          description: 'AI-powered photo editing app',
          primaryColor: 0xFF6366F1,
          features: ['photo_ai', 'authentication', 'in_app_purchase'],
        );
      case 'app2':
        return AppInfo(
          id: 'app2',
          name: 'VideoAI Studio',
          bundleId: 'com.rapidship.videoai',
          description: 'AI-powered video editing app',
          primaryColor: 0xFF10B981,
          features: ['video_ai', 'authentication', 'notifications'],
        );
      case 'app3':
        return AppInfo(
          id: 'app3',
          name: 'AI Creator Suite',
          bundleId: 'com.rapidship.aicreator',
          description: 'Complete AI content creation suite',
          primaryColor: 0xFF8B5CF6,
          features: ['photo_ai', 'video_ai', 'authentication', 'notifications', 'in_app_purchase'],
        );
      default:
        return AppInfo(
          id: _defaultApp,
          name: 'RapidShip App',
          bundleId: 'com.rapidship.default',
          description: 'Default RapidShip application',
          primaryColor: 0xFF6366F1,
          features: ['authentication'],
        );
    }
  }
  
  /// Check if a feature is enabled for the current app
  static bool isFeatureEnabled(String featureName) {
    return getAppInfo().features.contains(featureName);
  }
  
  /// Get all available features
  static List<String> getAvailableFeatures() {
    return [
      'photo_ai',
      'video_ai', 
      'authentication',
      'notifications',
      'in_app_purchase',
    ];
  }
}

/// App information model
class AppInfo {
  final String id;
  final String name;
  final String bundleId;
  final String description;
  final int primaryColor;
  final List<String> features;
  
  const AppInfo({
    required this.id,
    required this.name,
    required this.bundleId,
    required this.description,
    required this.primaryColor,
    required this.features,
  });
}
