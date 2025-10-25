#!/bin/bash

# RapidShip Build Script
# Optimizes and builds specific app for production

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if app ID is provided
if [ $# -eq 0 ]; then
    print_error "No app ID provided"
    echo "Usage: ./scripts/build_app.sh <app_id> [platform]"
    echo "Available apps: app1, app2, app3"
    echo "Available platforms: android, ios, web (default: android)"
    exit 1
fi

APP_ID=$1
PLATFORM=${2:-android}

# Validate app ID
case $APP_ID in
    app1|app2|app3)
        print_status "Building $APP_ID for $PLATFORM"
        ;;
    *)
        print_error "Invalid app ID: $APP_ID"
        echo "Valid apps: app1, app2, app3"
        exit 1
        ;;
esac

# Validate platform
case $PLATFORM in
    android|ios|web)
        ;;
    *)
        print_error "Invalid platform: $PLATFORM"
        echo "Valid platforms: android, ios, web"
        exit 1
        ;;
esac

print_status "Starting RapidShip build process..."

# Step 1: Optimize build
print_status "Step 1: Optimizing build for $APP_ID"
dart scripts/build_optimizer.dart $APP_ID

if [ $? -ne 0 ]; then
    print_error "Build optimization failed"
    exit 1
fi

print_success "Build optimization completed"

# Step 2: Get dependencies
print_status "Step 2: Getting Flutter dependencies"
flutter pub get

if [ $? -ne 0 ]; then
    print_error "Failed to get dependencies"
    exit 1
fi

print_success "Dependencies resolved"

# Step 3: Run tests (optional)
if [ "$3" = "--test" ]; then
    print_status "Step 3: Running tests"
    flutter test
    
    if [ $? -ne 0 ]; then
        print_warning "Some tests failed, but continuing with build"
    else
        print_success "All tests passed"
    fi
fi

# Step 4: Build for platform
print_status "Step 4: Building for $PLATFORM"

case $PLATFORM in
    android)
        flutter build apk --release
        if [ $? -eq 0 ]; then
            print_success "Android APK built successfully"
            print_status "APK location: build/app/outputs/flutter-apk/app-release.apk"
        else
            print_error "Android build failed"
            exit 1
        fi
        ;;
    ios)
        flutter build ios --release
        if [ $? -eq 0 ]; then
            print_success "iOS build completed successfully"
            print_status "iOS build location: build/ios/Release-iphoneos/"
        else
            print_error "iOS build failed"
            exit 1
        fi
        ;;
    web)
        flutter build web --release
        if [ $? -eq 0 ]; then
            print_success "Web build completed successfully"
            print_status "Web build location: build/web/"
        else
            print_error "Web build failed"
            exit 1
        fi
        ;;
esac

# Step 5: Build size analysis
print_status "Step 5: Analyzing build size"
flutter build $PLATFORM --analyze-size

print_success "Build process completed for $APP_ID on $PLATFORM"

# Step 6: Restore full architecture (for development)
print_status "Step 6: Restoring full architecture for development"
git checkout HEAD -- apps/ features/ 2>/dev/null || print_warning "Could not restore from git (this is normal if not in git repo)"

print_success "RapidShip build completed successfully! 🚀"
