# Changelog

All notable changes to Bảng Tỷ Giá Vàng E360 will be documented in this file.

## [1.0.1+3] - 2025-11-10 (Public Beta)

### 🚀 Deployment
- **Target**: Google Play Console - Public Beta Testing Track
- **Package**: com.bangtygia.e360.goldprice
- **Build**: Release AAB (41.3MB)

### 🔧 Fixed
- Resolved package name conflict with existing app on Play Store
- Removed duplicate MainActivity.kt files
- Fixed build errors for clean AAB generation

### 🏗️ Technical Changes
- Changed package name: `com.e360.bangtygia` → `com.bangtygia.e360.goldprice`
- Updated Android namespace and applicationId
- Reorganized Kotlin source files structure
- Clean build with optimized assets

### 📦 Build Info
- **Version Code**: 3
- **Version Name**: 1.0.1
- **Min SDK**: 21 (Android 5.0)
- **Target SDK**: 36
- **Compile SDK**: 34

---

## [1.0.0+2] - 2025-10-27 (Internal Testing)

### 🎉 Initial Release
- First production build for internal testing
- Core features implementation
- Basic gold price display functionality

### ✨ Features
- Real-time gold price tracking
- Multiple gold types support
- Clean and modern UI with ChakraPetch font
- E360 branding integration

### 📱 Platforms
- Android: Full support (SDK 21+)
- iOS: Full support
- App size optimized with tree-shaking

### 🔒 Security
- Signed with release keystore
- ProGuard obfuscation enabled
- Secure data handling

---

## Version History Summary

| Version | Code | Date | Track | Status |
|---------|------|------|-------|--------|
| 1.0.1 | 3 | 2025-11-10 | Public Beta | 🚀 Ready |
| 1.0.0 | 2 | 2025-10-27 | Internal | ✅ Tested |

---

## Deployment Notes

### Public Beta (v1.0.1+3)
- **Purpose**: Public beta testing before production release
- **Changes**: Package name fix for Play Store compatibility
- **Testing**: Open to beta testers via Google Play Console
- **Feedback**: Collecting user feedback for final release

### Next Release Plan
- Version: 1.0.2+4 or 1.1.0+5
- Target: Production release
- Features: Based on beta testing feedback
- Timeline: TBD based on beta results

---

## Links

- 📚 [Deployment Guide](./DEPLOYMENT_GUIDE.md)
- 📋 [Upload Checklist](./docs/deployment/UPLOAD_CHECKLIST.md)
- 🔄 [Package Name Fix](./PACKAGE_NAME_FIX.md)
- 🌐 [Google Play Console](https://play.google.com/console)
