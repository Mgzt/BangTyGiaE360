#!/bin/bash

# 🚀 Build Script for Bảng Tỷ Giá E360
# Usage: ./build_release.sh [apk|aab|both]

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default build type
BUILD_TYPE=${1:-both}

echo -e "${BLUE}🚀 Starting build process for Bảng Tỷ Giá E360...${NC}"

# Clean previous builds
echo -e "${YELLOW}🧹 Cleaning previous builds...${NC}"
~/flutter-sdk/bin/flutter clean
~/flutter-sdk/bin/flutter pub get

# Check if keystore exists
if [ ! -f "android/app/btg_key.jks" ]; then
    echo -e "${RED}❌ Keystore not found! Please ensure btg_key.jks is in android/app/${NC}"
    exit 1
fi

# Build based on type
case $BUILD_TYPE in
    "apk")
        echo -e "${GREEN}📱 Building Release APK...${NC}"
        ~/flutter-sdk/bin/flutter build apk --release
        ;;
    "aab")
        echo -e "${GREEN}📦 Building App Bundle...${NC}"
        ~/flutter-sdk/bin/flutter build appbundle --release
        ;;
    "both")
        echo -e "${GREEN}📱 Building Release APK...${NC}"
        ~/flutter-sdk/bin/flutter build apk --release
        echo -e "${GREEN}📦 Building App Bundle...${NC}"
        ~/flutter-sdk/bin/flutter build appbundle --release
        ;;
    *)
        echo -e "${RED}❌ Invalid build type. Use: apk, aab, or both${NC}"
        exit 1
        ;;
esac

# Show results
echo -e "${BLUE}✅ Build completed successfully!${NC}"
echo -e "${GREEN}📋 Build Results:${NC}"

if [ -f "build/app/outputs/flutter-apk/app-release.apk" ]; then
    APK_SIZE=$(ls -lh build/app/outputs/flutter-apk/app-release.apk | awk '{print $5}')
    echo -e "  📱 APK: ${APK_SIZE} - build/app/outputs/flutter-apk/app-release.apk"
fi

if [ -f "build/app/outputs/bundle/release/app-release.aab" ]; then
    AAB_SIZE=$(ls -lh build/app/outputs/bundle/release/app-release.aab | awk '{print $5}')
    echo -e "  📦 AAB: ${AAB_SIZE} - build/app/outputs/bundle/release/app-release.aab"
fi

echo -e "${GREEN}🎉 Ready for deployment to Google Play Store!${NC}"