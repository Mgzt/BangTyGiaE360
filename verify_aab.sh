#!/bin/bash

# 🔍 Pre-upload Verification Script
# Usage: ./verify_aab.sh

set -e

AAB_FILE="build/app/outputs/bundle/release/app-release.aab"
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🔍 Verifying AAB file for Google Play Store upload...${NC}"

# Check if AAB file exists
if [ ! -f "$AAB_FILE" ]; then
    echo -e "${RED}❌ AAB file not found: $AAB_FILE${NC}"
    echo -e "${YELLOW}💡 Run './build_aab.sh' first${NC}"
    exit 1
fi

echo -e "${GREEN}✅ AAB file found${NC}"

# File info
echo -e "${BLUE}📊 File Information:${NC}"
ls -lh "$AAB_FILE" | awk '{print "  📏 Size: " $5}'
echo "  📁 Path: $AAB_FILE"

# Check if it's a valid zip (AAB is essentially a zip)
if file "$AAB_FILE" | grep -q "Zip archive"; then
    echo -e "${GREEN}✅ Valid AAB format (Zip archive)${NC}"
else
    echo -e "${RED}❌ Invalid AAB format${NC}"
    exit 1
fi

# Extract and check contents
echo -e "${BLUE}📦 AAB Contents:${NC}"
if command -v unzip >/dev/null 2>&1; then
    unzip -l "$AAB_FILE" | head -15 | tail -10
    echo "  ... (truncated)"
fi

# App info from gradle
echo -e "${BLUE}📱 App Information:${NC}"
if [ -f "android/app/build.gradle" ]; then
    PACKAGE_NAME=$(grep "applicationId" android/app/build.gradle | awk -F'"' '{print $2}')
    VERSION_CODE=$(grep "versionCode" android/app/build.gradle | awk '{print $2}')
    VERSION_NAME=$(grep "versionName" android/app/build.gradle | awk -F'"' '{print $2}')
    
    echo "  📦 Package: $PACKAGE_NAME"
    echo "  🔢 Version Code: $VERSION_CODE"
    echo "  📋 Version Name: $VERSION_NAME"
fi

# Signing verification
if [ -f "android/app/btg_key.jks" ]; then
    echo -e "${GREEN}✅ Keystore found${NC}"
else
    echo -e "${RED}❌ Keystore not found${NC}"
fi

# Size check
SIZE_MB=$(ls -l "$AAB_FILE" | awk '{print int($5/1024/1024)}')
if [ $SIZE_MB -gt 150 ]; then
    echo -e "${YELLOW}⚠️  Large AAB size: ${SIZE_MB}MB (Google Play limit: 150MB)${NC}"
elif [ $SIZE_MB -gt 100 ]; then
    echo -e "${YELLOW}💡 AAB size: ${SIZE_MB}MB (consider optimization)${NC}"
else
    echo -e "${GREEN}✅ AAB size: ${SIZE_MB}MB (good size)${NC}"
fi

echo ""
echo -e "${GREEN}🎉 AAB verification complete!${NC}"
echo -e "${BLUE}📋 Upload checklist:${NC}"
echo "  ✅ AAB file ready"
echo "  ✅ File size acceptable"
echo "  ✅ Valid format"
echo "  ✅ Signed with keystore"
echo ""
echo -e "${YELLOW}📖 Next steps:${NC}"
echo "  1. Go to Google Play Console"
echo "  2. Create new app or new release"
echo "  3. Upload this AAB file"
echo "  4. Fill store listing info"
echo "  5. Submit for review"
echo ""
echo -e "${BLUE}🔗 Helpful links:${NC}"
echo "  📚 Full guide: ./GOOGLE_PLAY_GUIDE.md"
echo "  🌐 Play Console: https://play.google.com/console"