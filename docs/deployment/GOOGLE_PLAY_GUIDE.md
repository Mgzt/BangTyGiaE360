# 🏪 Google Play Console Upload Guide

## 📋 Checklist trước khi upload

### ✅ Files cần thiết
- [ ] `app-release.aab` (39MB) - đã build xong
- [ ] App icon 512x512px
- [ ] Feature graphic 1024x500px
- [ ] Screenshots (tối thiểu 2 ảnh)
- [ ] Privacy Policy URL (bắt buộc)

### ✅ Thông tin ứng dụng
- Package name: `com.example.bangtygia`
- App name: "Bảng Tỷ Giá Vàng E360"
- Category: Finance
- Content rating: Everyone
- Target audience: 18+

---

## 🚀 Bước 1: Tạo ứng dụng mới

### 1.1 Truy cập Google Play Console
1. Đi tới [Google Play Console](https://play.google.com/console)
2. Đăng nhập với Google Account
3. Nếu chưa có Developer Account, đăng ký ($25 một lần)

### 1.2 Tạo App mới
1. Click **"Create app"**
2. Điền thông tin:
   ```
   App name: Bảng Tỷ Giá Vàng E360
   Default language: Vietnamese
   App or game: App
   Free or paid: Free
   ```
3. Chọn **Declarations**:
   - [ ] ✅ Your app complies with Google Play policies
   - [ ] ✅ Your app is not primarily designed for children
4. Click **"Create app"**

---

## 📱 Bước 2: Thiết lập App Dashboard

### 2.1 App content (Nội dung ứng dụng)
**Bắt buộc hoàn thành trước khi upload AAB:**

#### A. Privacy Policy
1. Go to **Policy → Privacy Policy**
2. Add URL: `https://yourwebsite.com/privacy-policy`
3. Hoặc tạo nhanh tại [Privacy Policy Generator](https://www.privacypolicygenerator.info/)

#### B. App category
1. Go to **Policy → App category**
2. Select: **Finance**
3. Tags (optional): tỷ giá, vàng, finance

#### C. Content ratings
1. Go to **Policy → Content ratings**
2. Start questionnaire
3. Select **Finance** category
4. Answer all questions (chọn "No" cho tất cả violent/adult content)
5. Apply rating

#### D. Target audience
1. Go to **Policy → Target audience and content**
2. Age groups: **18 and older**
3. Appeal to children: **No**

#### E. Select an app category
1. **Category**: Finance
2. **Tags**: tỷ giá vàng, finance, currency

---

## 🎨 Bước 3: Store listing (Thông tin cửa hàng)

### 3.1 Main store listing
1. Go to **Grow → Main store listing**

#### App details
```
App name: Bảng Tỷ Giá Vàng E360
Short description (80 chars):
Theo dõi tỷ giá vàng realtime, cập nhật liên tục, giao diện đẹp và dễ sử dụng.

Full description (4000 chars):
🌟 BẢNG TỶ GIÁ VÀNG E360 - THEO DÕI TỶ GIÁ CHÍNH XÁC

Ứng dụng theo dõi tỷ giá vàng hàng đầu tại Việt Nam với:

✨ TÍNH NĂNG NỔI BẬT:
• Cập nhật tỷ giá realtime 24/7
• Giao diện đẹp, dễ sử dụng
• Thông tin chính xác từ các nguồn uy tín
• Hỗ trợ multiple currencies
• Dark/Light mode

🏆 THÔNG TIN TỶ GIÁ:
• Vàng SJC
• Vàng 24K, 18K, 14K
• USD, EUR, JPY
• Biểu đồ giá theo thời gian

💡 TẠI SAO CHỌN E360:
• Không quảng cáo phiền hà
• Tốc độ tải nhanh
• Tiết kiệm pin và dữ liệu
• Cập nhật thường xuyên

📱 TƯƠNG THÍCH:
• Android 5.0+ 
• Mọi kích thước màn hình
• Offline mode cơ bản

Tải ngay để theo dõi tỷ giá vàng mỗi ngày! 📈
```

### 3.2 Graphics (Hình ảnh)
**Bắt buộc:**

#### App icon
- Size: 512 x 512 pixels
- Format: PNG (32-bit)
- File từ: `docs/app-store-assets/playstore.png`

#### Feature graphic  
- Size: 1024 x 500 pixels
- Format: PNG hoặc JPEG
- Tạo mới hoặc dùng: `docs/app-store-assets/anhNoiBat.png` (resize)

#### Screenshots (tối thiểu 2 ảnh)
- Phone screenshots: 
  - Min: 320px
  - Max: 3840px
  - Aspect ratio: 16:9 to 2:3
- Dùng emulator để chụp hoặc files có sẵn:
  - `docs/app-store-assets/s1.png`
  - `docs/app-store-assets/s2.png` 
  - `docs/app-store-assets/s3.jpg`
  - `docs/app-store-assets/s4.png`

---

## 📦 Bước 4: Upload App Bundle

### 4.1 Tạo Release
1. Go to **Release → Production**
2. Click **"Create new release"**

### 4.2 Upload AAB
1. Click **"Upload"** 
2. Select file: `build/app/outputs/bundle/release/app-release.aab`
3. Wait for upload (39MB)
4. Google sẽ analyze AAB và show warnings/errors

### 4.3 Release details
```
Release name: 1.0.0 (2)
Release notes - Vietnamese:

🎉 Phiên bản đầu tiên của Bảng Tỷ Giá Vàng E360!

✨ Tính năng mới:
• Theo dõi tỷ giá vàng realtime
• Giao diện đẹp, dễ sử dụng  
• Hỗ trợ multiple currencies
• Dark/Light mode
• Tối ưu hiệu năng

🚀 Tải ngay để trải nghiệm!

Release notes - English:

🎉 First release of Gold Price E360!

✨ New features:
• Real-time gold price tracking
• Beautiful, easy-to-use interface
• Multiple currency support
• Dark/Light mode
• Performance optimized

🚀 Download now and enjoy!
```

---

## 🔍 Bước 5: Review và Submit

### 5.1 Pre-launch report
- Google sẽ tự động test app trên various devices
- Review crash reports và warnings
- Fix critical issues nếu có

### 5.2 Review checklist
- [ ] All required store listing info completed
- [ ] Privacy policy added
- [ ] Content rating completed
- [ ] App category selected
- [ ] Graphics uploaded (icon, feature, screenshots)
- [ ] AAB uploaded successfully
- [ ] Release notes added

### 5.3 Submit for review
1. Click **"Review release"**
2. Confirm all info is correct
3. Click **"Start rollout to production"**
4. Confirm rollout percentage (start with 5-10%)

---

## ⏱️ Timeline & Status

### Review process
- **Upload to review**: Instant
- **Google review**: 1-3 days (sometimes up to 7 days)
- **Status tracking**: Play Console → Policy status

### After approval
- **Live on Play Store**: 1-2 hours
- **Search visibility**: 24-48 hours
- **Analytics data**: 24-48 hours

---

## 🚨 Common Issues & Solutions

### Upload Issues
❌ **"Package name already exists"**
- Change package name in `android/app/build.gradle`
- Rebuild AAB

❌ **"App Bundle contains unoptimized APK"**  
- Make sure to build with `--release` flag
- Check signing configuration

❌ **"Missing required metadata"**
- Complete all required fields in App content
- Add privacy policy URL

### Review Rejections
❌ **"Misleading content"**
- Update app description to be more accurate
- Remove superlative claims

❌ **"Missing privacy policy"**  
- Add valid privacy policy URL
- Ensure policy covers data collection

❌ **"Target API level too low"**
- Update `compileSdkVersion` and `targetSdkVersion` in build.gradle
- Rebuild AAB

---

## 📞 Support Resources

### Official Help
- [Google Play Console Help](https://support.google.com/googleplay/android-developer/)
- [App Bundle Documentation](https://developer.android.com/guide/app-bundle)
- [Play Console Academy](https://playacademy.exceedlms.com/student/catalog)

### Tools
- [App Bundle Explorer](https://developer.android.com/studio/debug/apk-analyzer)
- [Play Console](https://play.google.com/console)
- [Asset Studio](https://romannurik.github.io/AndroidAssetStudio/)

---

## 🎯 Next Steps After Approval

1. **Monitor metrics**: Installs, crashes, ratings
2. **Respond to reviews**: Maintain good rating
3. **Update regularly**: Bug fixes, new features
4. **ASO optimization**: Keywords, screenshots, description
5. **Marketing**: Social media, website integration

---

**📧 Contact**: Nếu cần hỗ trợ, liên hệ developer team.

**⚡ Quick Upload**: Chỉ cần upload AAB file và điền thông tin cơ bản là có thể submit ngay!