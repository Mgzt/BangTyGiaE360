# 🚀 Deployment Guide - Bảng Tỷ Giá E360

## 📱 Build Artifacts Ready for Deployment

### ✅ **Files Ready for Upload**

1. **📦 App Bundle (Recommended for Google Play)**
   - Location: `build/app/outputs/bundle/release/app-release.aab`
   - Size: 39MB
   - Signed: ✅ Yes
   - Optimization: ✅ Maximum

2. **📱 APK Files (Alternative/Direct Install)**
   - Release APK: `build/app/outputs/flutter-apk/app-release.apk` (45MB)
   - Debug APK: `build/app/outputs/flutter-apk/app-debug.apk` (136MB)

## 🔐 **Signing Configuration**

- **Keystore**: `android/app/btg_key.jks`
- **Key Alias**: `key`
- **Certificate**: Self-signed, valid for 10,000 days
- **Password**: 123456 (Change for production!)

## 📝 **App Information**

- **Package Name**: `com.bangtygia.e360.goldprice`
- **App Name**: Bảng Tỷ Giá Vàng E360
- **Version**: 1.0.0
- **Build Number**: 2
- **Target SDK**: Android 34 (API level 34)
- **Min SDK**: Android 21 (API level 21)

## 🚀 **Google Play Console Steps**

### Quick Start
```bash
# Verify AAB is ready
./verify_aab.sh

# Check upload checklist
cat docs/deployment/UPLOAD_CHECKLIST.md
```

### Detailed Guides
- **📋 Quick Checklist**: [`docs/deployment/UPLOAD_CHECKLIST.md`](docs/deployment/UPLOAD_CHECKLIST.md)
- **📚 Complete Guide**: [`docs/deployment/GOOGLE_PLAY_GUIDE.md`](docs/deployment/GOOGLE_PLAY_GUIDE.md)

### 1. **Create App Listing**
1. Go to [Google Play Console](https://play.google.com/console)
2. Create new app
3. Fill app details:
   - App Name: "Bảng Tỷ Giá Vàng E360"
   - Description: "Ứng dụng theo dõi tỷ giá vàng realtime"
   - Category: Finance
   - Content Rating: Everyone

### 2. **Upload App Bundle**
1. Go to "Production" → "Create new release"
2. Upload `app-release.aab` (39MB)
3. Add release notes
4. Submit for review

### 3. **Required Assets**
Available in `docs/app-store-assets/`:
- App Icon: 512x512 PNG (`playstore.png`)
- Feature Graphic: 1024x500 PNG (`anhNoiBat.png`)
- Screenshots: `s1.png, s2.png, s3.jpg, s4.png`
- Screenshots: Phone, Tablet (if applicable)
- Privacy Policy URL (if collecting data)

## 🛠 **Development Commands**

```bash
# Build for development
flutter run

# Build release APK
flutter build apk --release

# Build App Bundle (recommended)
flutter build appbundle --release

# Install on device
flutter install

# Clean build
flutter clean && flutter pub get
```

## 📋 **Checklist Before Upload**

- [x] App builds successfully
- [x] Signed with release keystore  
- [x] Tested on physical device
- [x] Version number incremented
- [x] App bundle created
- [ ] Screenshots taken
- [ ] Store listing prepared
- [ ] Privacy policy created (if needed)
- [ ] Testing with internal testers

## 🔧 **Next Steps for Production**

1. **Security Hardening**:
   - Change keystore password from default
   - Store keystore securely
   - Setup proper signing in CI/CD

2. **Performance Optimization**:
   - Enable R8/ProGuard obfuscation
   - Optimize app size
   - Add performance monitoring

3. **CI/CD Setup**:
   - Automated testing
   - Automated builds
   - Automated deployment

## 📞 **Support**

For deployment issues or questions, refer to:
- [Flutter Deployment Guide](https://docs.flutter.dev/deployment/android)
- [Google Play Console Help](https://support.google.com/googleplay/android-developer)

---
*Generated on: October 22, 2025*
*Flutter Version: 3.24.5*
*Dart Version: 3.5.4*