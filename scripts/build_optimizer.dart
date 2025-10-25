/// Build optimizer script for RapidShip architecture
/// Removes unused apps and features before production build
library;

import 'dart:io';


/// Build optimizer for RapidShip architecture
class BuildOptimizer {
  static const String appsDir = 'apps';
  static const String featuresDir = 'features';
  
  /// Optimize build for specific app
  static Future<void> optimizeForApp(String targetApp) async {
    print('🚀 Starting build optimization for $targetApp...');
    
    // Step 1: Remove other apps
    await _removeOtherApps(targetApp);
    
    // Step 2: Remove unused features
    await _removeUnusedFeatures(targetApp);
    
    // Step 3: Clean Flutter
    await _cleanFlutter();
    
    print('✅ Build optimization completed for $targetApp');
  }
  
  /// Remove apps other than the target app
  static Future<void> _removeOtherApps(String targetApp) async {
    print('📁 Removing other apps...');
    
    final appsDirectory = Directory(appsDir);
    if (!appsDirectory.existsSync()) {
      print('⚠️  Apps directory not found');
      return;
    }
    
    final appDirectories = appsDirectory.listSync()
        .whereType<Directory>()
        .where((dir) => dir.path.split('/').last != targetApp);
    
    for (final appDir in appDirectories) {
      print('🗑️  Removing ${appDir.path}');
      await appDir.delete(recursive: true);
    }
    
    print('✅ Other apps removed');
  }
  
  /// Remove unused features based on app configuration
  static Future<void> _removeUnusedFeatures(String targetApp) async {
    print('🔧 Removing unused features...');
    
    // Get app configuration
    final appFeatures = _getAppFeatures(targetApp);
    final allFeatures = _getAllFeatures();
    final unusedFeatures = allFeatures.where((feature) => !appFeatures.contains(feature));
    
    final featuresDirectory = Directory(featuresDir);
    if (!featuresDirectory.existsSync()) {
      print('⚠️  Features directory not found');
      return;
    }
    
    for (final feature in unusedFeatures) {
      final featureDir = Directory('$featuresDir/$feature');
      if (featureDir.existsSync()) {
        print('🗑️  Removing unused feature: $feature');
        await featureDir.delete(recursive: true);
      }
    }
    
    print('✅ Unused features removed');
  }
  
  /// Clean Flutter project
  static Future<void> _cleanFlutter() async {
    print('🧹 Cleaning Flutter project...');
    
    final result = await Process.run('flutter', ['clean']);
    if (result.exitCode == 0) {
      print('✅ Flutter clean completed');
    } else {
      print('❌ Flutter clean failed: ${result.stderr}');
    }
  }
  
  /// Get features for specific app
  static List<String> _getAppFeatures(String appId) {
    // This would typically read from app configuration
    // For now, using hardcoded values based on the architecture
    switch (appId) {
      case 'app1':
        return ['photo_ai', 'authentication', 'in_app_purchase'];
      case 'app2':
        return ['video_ai', 'authentication', 'notifications'];
      case 'app3':
        return ['photo_ai', 'video_ai', 'authentication', 'notifications', 'in_app_purchase'];
      default:
        return ['authentication'];
    }
  }
  
  /// Get all available features
  static List<String> _getAllFeatures() {
    return [
      'photo_ai',
      'video_ai',
      'authentication',
      'notifications',
      'in_app_purchase',
      'shared_widgets',
    ];
  }
  
  /// Restore full architecture (for development)
  static Future<void> restoreFullArchitecture() async {
    print('🔄 Restoring full architecture...');
    
    // This would restore all apps and features
    // In a real implementation, you'd restore from git or backup
    print('⚠️  Full architecture restore not implemented yet');
    print('💡 Use git to restore: git checkout HEAD -- apps/ features/');
  }
  
  /// Get build size information
  static Future<void> getBuildSize() async {
    print('📊 Getting build size information...');
    
    final result = await Process.run('flutter', ['build', 'apk', '--analyze-size']);
    if (result.exitCode == 0) {
      print('✅ Build size analysis completed');
      print(result.stdout);
    } else {
      print('❌ Build size analysis failed: ${result.stderr}');
    }
  }
}

/// Main function for command line usage
void main(List<String> arguments) async {
  if (arguments.isEmpty) {
    print('Usage: dart scripts/build_optimizer.dart <app_id>');
    print('Available apps: app1, app2, app3');
    print('Example: dart scripts/build_optimizer.dart app1');
    return;
  }
  
  final targetApp = arguments.first;
  final validApps = ['app1', 'app2', 'app3'];
  
  if (!validApps.contains(targetApp)) {
    print('❌ Invalid app ID: $targetApp');
    print('Valid apps: ${validApps.join(', ')}');
    return;
  }
  
  await BuildOptimizer.optimizeForApp(targetApp);
}
