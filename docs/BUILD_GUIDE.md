# RapidShip Build Guide

This guide explains how to build and optimize your RapidShip applications for production.

## 🏗️ Build Process Overview

The RapidShip architecture includes automated build optimization that:
1. Removes unused apps and features
2. Cleans the Flutter project
3. Builds for the specified platform
4. Analyzes build size
5. Restores full architecture for development

## 🚀 Quick Build Commands

### Basic Build
```bash
# Build app1 for Android
./scripts/build_app.sh app1 android

# Build app2 for iOS
./scripts/build_app.sh app2 ios

# Build app3 for Web
./scripts/build_app.sh app3 web
```

### Build with Tests
```bash
# Run tests before building
./scripts/build_app.sh app1 android --test
```

## 📱 Platform-Specific Builds

### Android Builds
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS Builds
```bash
# Debug build
flutter build ios --debug

# Release build
flutter build ios --release

# Archive for App Store
flutter build ipa --release
```

### Web Builds
```bash
# Debug build
flutter build web --debug

# Release build
flutter build web --release
```

## 🔧 Manual Build Optimization

If you need to manually optimize the build:

### 1. Remove Other Apps
```bash
# Remove apps other than your target
rm -rf apps/app2 apps/app3  # Keep only app1
```

### 2. Remove Unused Features
```bash
# Remove features not used by your app
# For app1 (PhotoAI Pro), remove:
rm -rf features/video_ai
```

### 3. Clean and Build
```bash
flutter clean
flutter pub get
flutter build apk --release
```

### 4. Restore Full Architecture
```bash
# Restore from git
git checkout HEAD -- apps/ features/
```

## 📊 Build Size Analysis

### Analyze Build Size
```bash
# Analyze APK size
flutter build apk --analyze-size

# Analyze iOS build
flutter build ios --analyze-size

# Analyze web build
flutter build web --analyze-size
```

### Size Optimization Tips
1. **Remove unused features** before building
2. **Use tree-shaking** (automatic with Flutter)
3. **Optimize images** and assets
4. **Remove debug code** in release builds
5. **Use ProGuard** for Android (automatic)

## 🏭 CI/CD Integration

### GitHub Actions Example
```yaml
name: Build RapidShip Apps

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build-app1:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v3
    - uses: subosito/flutter-action@v2
      with:
        flutter-version: '3.7.2'
    
    - name: Build App1
      run: ./scripts/build_app.sh app1 android
    
    - name: Upload APK
      uses: actions/upload-artifact@v3
      with:
        name: app1-apk
        path: build/app/outputs/flutter-apk/app-release.apk
```

### Multiple App Builds
```yaml
strategy:
  matrix:
    app: [app1, app2, app3]
    platform: [android, ios, web]

steps:
- name: Build ${{ matrix.app }} for ${{ matrix.platform }}
  run: ./scripts/build_app.sh ${{ matrix.app }} ${{ matrix.platform }}
```

## 🔍 Build Troubleshooting

### Common Issues

#### 1. Import Errors
```bash
# Solution: Clean and get dependencies
flutter clean
flutter pub get
```

#### 2. Feature Not Found
```bash
# Check if feature exists
ls features/
# Ensure feature is in app configuration
```

#### 3. Build Size Too Large
```bash
# Analyze what's taking space
flutter build apk --analyze-size
# Remove unused features
# Check for large assets
```

#### 4. iOS Build Issues
```bash
# Clean iOS build
cd ios && rm -rf build/ && cd ..
flutter clean
flutter pub get
flutter build ios
```

### Debug Build Information
```bash
# Show build configuration
flutter build apk --verbose

# Show dependency tree
flutter pub deps

# Show build timeline
flutter build apk --timeline
```

## 📋 Build Checklist

### Before Building
- [ ] Target app is configured correctly
- [ ] Unused features are removed
- [ ] Dependencies are up to date
- [ ] Tests are passing
- [ ] Code is clean and formatted

### During Build
- [ ] Build process completes without errors
- [ ] Build size is within acceptable limits
- [ ] All features work as expected
- [ ] App launches successfully

### After Build
- [ ] Test the built app thoroughly
- [ ] Verify all features work
- [ ] Check performance
- [ ] Restore full architecture
- [ ] Commit any necessary changes

## 🚀 Advanced Build Options

### Custom Build Scripts
```bash
#!/bin/bash
# Custom build script for specific requirements

APP_ID=$1
PLATFORM=$2
ENVIRONMENT=$3

# Set environment-specific configurations
if [ "$ENVIRONMENT" = "staging" ]; then
    # Use staging API endpoints
    export API_BASE_URL="https://staging-api.example.com"
fi

# Build with custom parameters
flutter build $PLATFORM --release --dart-define=ENVIRONMENT=$ENVIRONMENT
```

### Environment-Specific Builds
```bash
# Development build
flutter build apk --debug --dart-define=ENVIRONMENT=development

# Staging build
flutter build apk --release --dart-define=ENVIRONMENT=staging

# Production build
flutter build apk --release --dart-define=ENVIRONMENT=production
```

## 📊 Build Metrics

### Target Build Sizes
- **Android APK**: < 50MB
- **iOS App**: < 100MB
- **Web Bundle**: < 10MB

### Performance Targets
- **App Launch Time**: < 3 seconds
- **Feature Load Time**: < 1 second
- **Memory Usage**: < 200MB

## 🔧 Build Optimization Tips

1. **Use `--split-per-abi`** for Android to create smaller APKs
2. **Enable R8/ProGuard** for Android code shrinking
3. **Use `--tree-shake-icons`** to remove unused icons
4. **Optimize images** with appropriate formats and sizes
5. **Remove unused dependencies** from pubspec.yaml
6. **Use `--obfuscate`** for release builds to protect code

## 📚 Additional Resources

- [Flutter Build Documentation](https://docs.flutter.dev/deployment)
- [Android App Bundle Guide](https://developer.android.com/guide/app-bundle)
- [iOS App Store Guidelines](https://developer.apple.com/app-store/review/guidelines/)
- [Web Performance Best Practices](https://web.dev/performance/)
