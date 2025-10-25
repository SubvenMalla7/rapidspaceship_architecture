# RapidShip Development Guide

This guide explains how to develop and extend the RapidShip architecture.

## 🏗️ Architecture Overview

The RapidShip architecture is built on these core principles:
- **Modular Design**: Each feature is independent and reusable
- **App-Specific Configuration**: Each app has its own pages, logic, and UI
- **Shared Features**: Common functionality is shared across apps
- **Build Optimization**: Unused code is automatically removed

## 📁 Directory Structure Explained

```
/flutter_RapidShip
├── /apps/                  # Individual app configurations
│   ├── /app1/             # PhotoAI Pro
│   │   ├── /pages/        # App-specific pages
│   │   ├── /logic/        # App-specific business logic
│   │   └── /ui/           # App-specific UI components
│   ├── /app2/             # VideoAI Studio
│   └── /app3/             # AI Creator Suite
│
├── /features/             # Shared feature modules
│   ├── /photo_ai/         # Photo AI processing
│   ├── /video_ai/         # Video AI processing
│   ├── /authentication/   # User authentication
│   ├── /notifications/    # Push & local notifications
│   ├── /in_app_purchase/  # RevenueCat integration
│   └── /shared_widgets/   # Reusable UI components
│
├── /core/                 # Core architecture files
│   ├── app_config.dart    # App configuration management
│   └── feature_manager.dart # Feature initialization
│
├── /lib/                  # Main application entry point
└── /scripts/              # Build optimization scripts
```

## 🚀 Getting Started

### 1. Setup Development Environment
```bash
# Clone the repository
git clone <your-repo-url>
cd rapidship_architecture

# Get dependencies
flutter pub get

# Run the default app
flutter run
```

### 2. Switch Between Apps
```dart
// In lib/core/app_config.dart
// Change the active app
AppConfig.setActiveApp('app1'); // PhotoAI Pro
AppConfig.setActiveApp('app2'); // VideoAI Studio
AppConfig.setActiveApp('app3'); // AI Creator Suite
```

### 3. Development Workflow
```bash
# 1. Make changes to shared features
# 2. Test with different apps
# 3. Build optimized version
./scripts/build_app.sh app1 android
```

## 🛠️ Adding a New App

### Step 1: Create App Structure
```bash
# Create app directory
mkdir -p apps/app4/{pages,logic,ui}

# Create basic files
touch apps/app4/pages/home_page.dart
touch apps/app4/logic/app_logic.dart
touch apps/app4/ui/app_theme.dart
```

### Step 2: Configure App
```dart
// In lib/core/app_config.dart
case 'app4':
  return AppInfo(
    id: 'app4',
    name: 'New App',
    bundleId: 'com.rapidship.newapp',
    description: 'Description of your new app',
    primaryColor: 0xFF3B82F6,
    features: ['authentication', 'notifications'],
  );
```

### Step 3: Create App Pages
```dart
// apps/app4/pages/home_page.dart
import 'package:flutter/material.dart';

class NewAppHomePage extends StatelessWidget {
  const NewAppHomePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New App'),
      ),
      body: const Center(
        child: Text('Welcome to New App!'),
      ),
    );
  }
}
```

### Step 4: Update Main App
```dart
// In lib/main.dart
import 'apps/app4/pages/home_page.dart' as app4;

// Add to _getAppHomePage()
case 'app4':
  return const app4.NewAppHomePage();
```

## 🔧 Adding a New Feature

### Step 1: Create Feature Structure
```bash
# Create feature directory
mkdir -p features/new_feature

# Create feature files
touch features/new_feature/new_feature_service.dart
touch features/new_feature/new_feature_provider.dart
```

### Step 2: Implement Feature Service
```dart
// features/new_feature/new_feature_service.dart
abstract class NewFeatureService {
  Future<String> processData(String input);
}

class NewFeatureServiceImpl implements NewFeatureService {
  @override
  Future<String> processData(String input) async {
    // Implement your feature logic
    await Future.delayed(const Duration(seconds: 1));
    return 'Processed: $input';
  }
}
```

### Step 3: Create Feature Provider
```dart
// features/new_feature/new_feature_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NewFeatureState {
  final bool isLoading;
  final String? result;
  final String? error;
  
  const NewFeatureState({
    this.isLoading = false,
    this.result,
    this.error,
  });
}

final newFeatureProvider = StateNotifierProvider<NewFeatureNotifier, NewFeatureState>((ref) {
  return NewFeatureNotifier();
});

class NewFeatureNotifier extends StateNotifier<NewFeatureState> {
  NewFeatureNotifier() : super(const NewFeatureState());
  
  Future<void> processData(String input) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Implement processing logic
      await Future.delayed(const Duration(seconds: 1));
      state = state.copyWith(
        isLoading: false,
        result: 'Processed: $input',
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}
```

### Step 4: Update Feature Manager
```dart
// In lib/core/feature_manager.dart
static Future<void> _initializeNewFeature() async {
  // Initialize your feature
  await Future.delayed(const Duration(milliseconds: 100));
}
```

### Step 5: Add to App Configuration
```dart
// In lib/core/app_config.dart
// Add 'new_feature' to the features list for apps that need it
features: ['authentication', 'new_feature'],
```

## 🎨 Customizing App UI

### App-Specific Themes
```dart
// apps/app1/ui/app_theme.dart
import 'package:flutter/material.dart';

class App1Theme {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF6366F1), // Indigo
      ),
      useMaterial3: true,
    );
  }
  
  static ThemeData get darkTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF6366F1),
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
    );
  }
}
```

### App-Specific Widgets
```dart
// apps/app1/ui/custom_button.dart
import 'package:flutter/material.dart';

class App1CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  
  const App1CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6366F1),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(text),
    );
  }
}
```

## 🔄 State Management

### Using Riverpod Providers
```dart
// In your widget
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final photoAIState = ref.watch(photoAIProvider);
    
    return Scaffold(
      body: Column(
        children: [
          if (authState.isLoading) const CircularProgressIndicator(),
          if (photoAIState.error != null) Text(photoAIState.error!),
          // Your UI here
        ],
      ),
    );
  }
}
```

### Creating Custom Providers
```dart
// Create a provider for app-specific state
final appSpecificProvider = StateNotifierProvider<AppSpecificNotifier, AppSpecificState>((ref) {
  return AppSpecificNotifier();
});

class AppSpecificState {
  final String data;
  final bool isLoading;
  
  const AppSpecificState({
    this.data = '',
    this.isLoading = false,
  });
}

class AppSpecificNotifier extends StateNotifier<AppSpecificState> {
  AppSpecificNotifier() : super(const AppSpecificState());
  
  void updateData(String newData) {
    state = state.copyWith(data: newData);
  }
}
```

## 🧪 Testing

### Unit Tests
```dart
// test/features/photo_ai/photo_ai_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:rapidship_architecture/features/photo_ai/photo_ai_service.dart';

void main() {
  group('PhotoAI Service', () {
    test('should enhance image', () async {
      final service = TensorFlowPhotoAIService();
      // Test implementation
    });
  });
}
```

### Widget Tests
```dart
// test/apps/app1/pages/home_page_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rapidship_architecture/apps/app1/pages/home_page.dart';

void main() {
  testWidgets('PhotoAI Home Page should display correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PhotoAIHomePage(),
      ),
    );
    
    expect(find.text('Welcome to PhotoAI Pro'), findsOneWidget);
  });
}
```

## 🔍 Debugging

### Debug Mode Features
```dart
// Enable debug logging
if (kDebugMode) {
  print('Feature $featureName initialized successfully');
}
```

### Debug App Configuration
```dart
// Check which app is active
print('Active app: ${AppConfig.activeApp}');
print('App info: ${AppConfig.getAppInfo()}');
print('Available features: ${AppConfig.getAvailableFeatures()}');
```

### Debug Feature States
```dart
// Check if features are available
print('Auth available: ${FeatureManager.isFeatureAvailable('authentication')}');
print('Photo AI available: ${FeatureManager.isFeatureAvailable('photo_ai')}');
```

## 📦 Package Management

### Adding Dependencies
```yaml
# pubspec.yaml
dependencies:
  flutter:
    sdk: flutter
  # Add your dependencies here
  new_package: ^1.0.0
```

### Managing Feature Dependencies
```dart
// Only import dependencies when feature is enabled
if (AppConfig.isFeatureEnabled('photo_ai')) {
  // Import photo AI dependencies
}
```

## 🚀 Performance Optimization

### Lazy Loading
```dart
// Load features only when needed
class LazyFeatureLoader {
  static Future<void> loadFeature(String featureName) async {
    if (!FeatureManager.isFeatureAvailable(featureName)) {
      await FeatureManager._initializeFeature(featureName);
    }
  }
}
```

### Memory Management
```dart
// Dispose resources when not needed
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authProvider, (previous, next) {
      // Handle auth state changes
    });
    
    return Container();
  }
}
```

## 📚 Best Practices

### Code Organization
1. **Keep features independent** - Don't create circular dependencies
2. **Use consistent naming** - Follow Dart naming conventions
3. **Document your code** - Add comments for complex logic
4. **Test thoroughly** - Write tests for all features

### Architecture Guidelines
1. **Single Responsibility** - Each feature should have one purpose
2. **Open/Closed Principle** - Open for extension, closed for modification
3. **Dependency Inversion** - Depend on abstractions, not concretions
4. **Interface Segregation** - Create focused interfaces

### Development Workflow
1. **Start with placeholders** - Implement basic structure first
2. **Iterate quickly** - Test with different apps frequently
3. **Optimize later** - Focus on functionality first, optimization second
4. **Document changes** - Keep documentation up to date

## 🔧 Troubleshooting

### Common Issues
1. **Import errors** - Check file paths and exports
2. **Feature not loading** - Verify feature initialization
3. **State not updating** - Check provider setup
4. **Build failures** - Clean and rebuild

### Debug Commands
```bash
# Check for issues
flutter analyze
flutter doctor

# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

## 📖 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Documentation](https://riverpod.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Testing Guide](https://docs.flutter.dev/testing)
