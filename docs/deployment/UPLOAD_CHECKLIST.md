# 📋 Google Play Store Upload Checklist

## 🚀 Files chuẩn bị sẵn

- [x] **AAB File**: `build/app/outputs/bundle/release/app-release.aab` (39MB)
- [x] **Keystore**: `android/app/btg_key.jks` 
- [x] **App Icons**: `docs/app-store-assets/playstore.png`
- [x] **Screenshots**: `docs/app-store-assets/s1.png, s2.png, s3.jpg, s4.png`
- [x] **Feature Graphics**: `docs/app-store-assets/anhNoiBat.png`

## 📝 Thông tin App

- **Package Name**: `com.bangtygia.e360.goldprice`
- **App Name**: Bảng Tỷ Giá Vàng E360
- **Version**: 1.0.0
- **Category**: Finance
- **Age Rating**: Everyone (PEGI 3)
- **Content**: No violence, no adult content

## 🏪 Google Play Console Steps

### Phase 1: App Setup
- [ ] Create Google Play Developer account ($25)
- [ ] Create new app in Play Console
- [ ] Set app name: "Bảng Tỷ Giá Vàng E360"
- [ ] Select language: Vietnamese  
- [ ] Choose: App (not Game)
- [ ] Select: Free app

### Phase 2: App Content (Bắt buộc)
- [ ] **Privacy Policy**: Add URL to privacy policy
- [ ] **App Category**: Finance
- [ ] **Content Rating**: Complete questionnaire → Everyone
- [ ] **Target Audience**: 18 and older
- [ ] **Select app category**: Finance
- [ ] **Data Safety**: Complete data collection info

### Phase 3: Store Listing
- [ ] **App Name**: Bảng Tỷ Giá Vàng E360
- [ ] **Short Description** (80 chars):
  ```
  Theo dõi tỷ giá vàng realtime, cập nhật liên tục, giao diện đẹp.
  ```
- [ ] **Full Description** (4000 chars max) - see GOOGLE_PLAY_GUIDE.md
- [ ] **App Icon**: Upload 512x512 PNG
- [ ] **Feature Graphic**: Upload 1024x500 image  
- [ ] **Screenshots**: Upload 2-8 phone screenshots
- [ ] **Contact Details**: Email, website (optional)

### Phase 4: Release
- [ ] Go to **Production** release
- [ ] Click **Create new release**
- [ ] Upload **AAB file**: `app-release.aab`
- [ ] Add **Release Notes** (Vietnamese + English)
- [ ] Set **Release Name**: 1.0.0 (2)

### Phase 5: Review & Submit
- [ ] Review all information
- [ ] Check pre-launch report (auto-generated)
- [ ] Fix any critical issues
- [ ] **Submit for Review**
- [ ] Set rollout percentage: 5-10% initially

## ⚡ Quick Commands

```bash
# Verify AAB ready for upload
./verify_aab.sh

# Build new AAB if needed  
./build_aab.sh

# Build both AAB and APK
./build_release.sh both
```

## 🕐 Timeline

- **Upload**: Instant
- **Google Review**: 1-3 days (max 7 days)
- **Live on Store**: 1-2 hours after approval
- **Search Visible**: 24-48 hours

## 🚨 Common Rejections

- [ ] **Missing Privacy Policy** → Add valid URL
- [ ] **Incomplete Content Rating** → Answer all questions
- [ ] **Wrong Target Audience** → Set 18+ for finance apps
- [ ] **Poor App Description** → Be specific, avoid superlatives
- [ ] **Missing Screenshots** → Add at least 2 phone screenshots

## 📞 Emergency Contacts

- **Google Play Support**: [https://support.google.com/googleplay/android-developer/](https://support.google.com/googleplay/android-developer/)
- **Developer Policy**: [https://play.google.com/about/developer-content-policy/](https://play.google.com/about/developer-content-policy/)

## ✅ Final Verification

Run before upload:
```bash
./verify_aab.sh
```

Expected output:
- ✅ AAB file ready
- ✅ File size: 39MB (acceptable)  
- ✅ Valid format
- ✅ Signed with keystore

---

**🎯 Quick Upload**: Chỉ cần làm theo checklist này là có thể upload thành công trong 30 phút!