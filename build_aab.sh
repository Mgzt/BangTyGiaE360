#!/bin/bash

# 📦 Quick AAB Build Script for Google Play Store
# Usage: ./build_aab.sh

set -e

echo "🚀 Building AAB for Google Play Store..."

# Clean and get dependencies
echo "🧹 Cleaning..."
~/flutter-sdk/bin/flutter clean
~/flutter-sdk/bin/flutter pub get

# Build AAB
echo "📦 Building App Bundle..."
~/flutter-sdk/bin/flutter build appbundle --release

# Show result
if [ -f "build/app/outputs/bundle/release/app-release.aab" ]; then
    AAB_SIZE=$(ls -lh build/app/outputs/bundle/release/app-release.aab | awk '{print $5}')
    echo ""
    echo "✅ AAB Build Complete!"
    echo "📦 File: build/app/outputs/bundle/release/app-release.aab"
    echo "📏 Size: ${AAB_SIZE}"
    echo ""
    echo "🎉 Ready to upload to Google Play Console!"
else
    echo "❌ Build failed - AAB file not found"
    exit 1
fi