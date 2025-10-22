#!/bin/bash

# 🏷️ Version Bump Script for Bảng Tỷ Giá E360
# Usage: ./bump_version.sh [major|minor|patch|build]

set -e

VERSION_TYPE=${1:-build}
PUBSPEC_FILE="pubspec.yaml"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

if [ ! -f "$PUBSPEC_FILE" ]; then
    echo -e "${RED}❌ pubspec.yaml not found!${NC}"
    exit 1
fi

# Get current version
CURRENT_VERSION=$(grep "^version:" $PUBSPEC_FILE | sed 's/version: //')
echo -e "${YELLOW}📋 Current version: $CURRENT_VERSION${NC}"

# Parse version components
VERSION_NUMBER=$(echo $CURRENT_VERSION | cut -d'+' -f1)
BUILD_NUMBER=$(echo $CURRENT_VERSION | cut -d'+' -f2)

MAJOR=$(echo $VERSION_NUMBER | cut -d'.' -f1)
MINOR=$(echo $VERSION_NUMBER | cut -d'.' -f2)
PATCH=$(echo $VERSION_NUMBER | cut -d'.' -f3)

# Bump version based on type
case $VERSION_TYPE in
    "major")
        MAJOR=$((MAJOR + 1))
        MINOR=0
        PATCH=0
        BUILD_NUMBER=$((BUILD_NUMBER + 1))
        ;;
    "minor")
        MINOR=$((MINOR + 1))
        PATCH=0
        BUILD_NUMBER=$((BUILD_NUMBER + 1))
        ;;
    "patch")
        PATCH=$((PATCH + 1))
        BUILD_NUMBER=$((BUILD_NUMBER + 1))
        ;;
    "build")
        BUILD_NUMBER=$((BUILD_NUMBER + 1))
        ;;
    *)
        echo -e "${RED}❌ Invalid version type. Use: major, minor, patch, or build${NC}"
        exit 1
        ;;
esac

NEW_VERSION="${MAJOR}.${MINOR}.${PATCH}+${BUILD_NUMBER}"

# Update pubspec.yaml
sed -i.backup "s/^version:.*/version: $NEW_VERSION/" $PUBSPEC_FILE

echo -e "${GREEN}✅ Version bumped to: $NEW_VERSION${NC}"
echo -e "${YELLOW}📝 Remember to commit this change!${NC}"

# Optional: Auto commit
read -p "🤔 Do you want to commit this version bump? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git add $PUBSPEC_FILE
    git commit -m "📦 Bump version to $NEW_VERSION"
    echo -e "${GREEN}✅ Version committed!${NC}"
fi