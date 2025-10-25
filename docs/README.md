# Flutter RapidShip Architecture

A sophisticated multi-app architecture that enables you to manage multiple applications sharing the same core functionalities while maintaining unique designs and configurations.

## 🚀 Overview

Our Flutter setup is designed as a RapidShip architecture, enabling you to manage multiple applications that share the same core functionalities while maintaining unique designs and configurations. Each application includes its own UI design, bundle ID, business logic, AI modules, notification system, and payment integration.

**Why This Approach?**
- **70% Development Time Reduction**: Instead of building each app from scratch, we reuse proven, battle-tested components
- **Consistent Quality**: Shared features ensure consistent behavior across all apps
- **Easy Maintenance**: Update shared features once, benefit across all apps
- **Scalable**: Add new apps by simply configuring features and UI

## 📁 Project Structure

```
/flutter_RapidShip
├── /apps                    # Individual app configurations
│   ├── /app1               # PhotoAI Pro
│   │   ├── /pages          # App-specific pages
│   │   ├── /logic          # App-specific business logic
│   │   └── /ui             # App-specific UI components
│   ├── /app2               # VideoAI Studio
│   └── /app3               # AI Creator Suite
│
├── /features               # Shared feature modules
│   ├── /photo_ai          # Photo AI processing
│   ├── /video_ai          # Video AI processing
│   ├── /authentication    # User authentication
│   ├── /notifications     # Push & local notifications
│   ├── /in_app_purchase   # RevenueCat integration
│   └── /shared_widgets    # Reusable UI components
│
├── /core                  # Core architecture files
│   ├── app_config.dart    # App configuration management
│   └── feature_manager.dart # Feature initialization
│
├── /scripts              # Build optimization scripts
│   ├── build_optimizer.dart
│   └── build_app.sh
│
├── /docs                 # Documentation
└── /lib                  # Main application entry point
```

## 🏗️ Architecture Components

### Core System
- **AppConfig**: Manages which app and features are active
- **FeatureManager**: Handles dynamic feature loading and initialization
- **Build Optimizer**: Removes unused apps and features before production builds

### Shared Features
- **Authentication**: Firebase Auth + Google Sign-In
- **Photo AI**: Image processing and enhancement (placeholder)
- **Video AI**: Video processing and stabilization (placeholder)
- **Notifications**: Firebase Messaging + Local notifications
- **In-App Purchase**: RevenueCat integration
- **Shared Widgets**: Loading, error, and UI components

### Sample Apps
- **App1 (PhotoAI Pro)**: Photo editing with AI features
- **App2 (VideoAI Studio)**: Video processing with AI features
- **App3 (AI Creator Suite)**: Complete AI content creation suite

## 🚀 Quick Start

### 1. Setup
```bash
# Clone the repository
git clone <your-repo-url>
cd rapidship_architecture

# Get dependencies
flutter pub get
```

### 2. Development
```bash
# Run the default app (app1)
flutter run

# Switch to different app by modifying lib/core/app_config.dart
# Set AppConfig.setActiveApp('app2') for VideoAI Studio
# Set AppConfig.setActiveApp('app3') for AI Creator Suite
```

### 3. Production Build
```bash
# Build optimized version for app1
./scripts/build_app.sh app1 android

# Build for different platforms
./scripts/build_app.sh app2 ios
./scripts/build_app.sh app3 web
```

## 🔧 Build Optimization Process

### Before Production Build:
1. **Remove Other Apps**: Keep only the target app in `/apps`
2. **Remove Unused Features**: Delete unused feature folders
3. **Clean & Build**: Run Flutter clean and let tree-shaking optimize bundle size

### Automated Build Script
```bash
# The build script automatically:
# 1. Removes unused apps and features
# 2. Cleans Flutter project
# 3. Builds for specified platform
# 4. Analyzes build size
# 5. Restores full architecture for development
```

## 📱 Sample Apps

### App1: PhotoAI Pro
- **Features**: Photo AI, Authentication, In-App Purchase
- **Bundle ID**: com.rapidship.photoai
- **Primary Color**: Indigo (#6366F1)
- **Description**: AI-powered photo editing app

### App2: VideoAI Studio
- **Features**: Video AI, Authentication, Notifications
- **Bundle ID**: com.rapidship.videoai
- **Primary Color**: Emerald (#10B981)
- **Description**: AI-powered video editing app

### App3: AI Creator Suite
- **Features**: Photo AI, Video AI, Authentication, Notifications, In-App Purchase
- **Bundle ID**: com.rapidship.aicreator
- **Primary Color**: Purple (#8B5CF6)
- **Description**: Complete AI content creation suite

## 🛠️ Development Workflow

### Adding a New App
1. Create new app folder in `/apps/app4/`
2. Add app configuration in `lib/core/app_config.dart`
3. Create app-specific pages, logic, and UI
4. Test with `AppConfig.setActiveApp('app4')`

### Adding a New Feature
1. Create feature folder in `/features/new_feature/`
2. Implement feature service and provider
3. Add feature to app configurations as needed
4. Update `FeatureManager` to initialize the feature

### Modifying Shared Features
- **For all apps**: Modify directly in `/features/`
- **For specific app**: Create wrapper in app folder that extends shared feature

## ⚠️ Important Notes

### Platform Folders (iOS/Android)
- Each Apple Developer account must have its own `/ios` and `/android` folders
- Build on isolated Virtual MacOS instances to avoid Apple detection
- Move only Dart code between builds
- Never copy `/ios` or `/android` folders between projects

### Feature Development
- Start with placeholder implementations
- Add actual AI/ML services later
- Use feature flags for different versions
- Keep features modular and independent

## 📊 Benefits

- **70% Faster Development**: Reuse proven components
- **Consistent Quality**: Shared features ensure reliability
- **Easy Scaling**: Add new apps with minimal effort
- **Maintainable**: Update once, benefit everywhere
- **Optimized Builds**: Remove unused code automatically

## 🔍 Troubleshooting

### Common Issues
1. **Import Errors**: Ensure all feature imports are correct
2. **Build Failures**: Run `flutter clean` and `flutter pub get`
3. **Feature Not Loading**: Check `FeatureManager.initializeFeatures()`
4. **App Not Switching**: Verify `AppConfig.setActiveApp()` call

### Debug Mode
```dart
// Enable debug logging
if (kDebugMode) {
  print('Feature $featureName initialized successfully');
}
```

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod State Management](https://riverpod.dev/)
- [Firebase Integration](https://firebase.flutter.dev/)
- [RevenueCat Documentation](https://docs.revenuecat.com/)

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Make changes
4. Test with multiple apps
5. Submit pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.
