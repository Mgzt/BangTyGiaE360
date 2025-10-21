# 🚨 ISSUES TO FIX - BangTyGiaE360

## 📋 Tổng quan
Tài liệu này liệt kê tất cả các vấn đề cần được sửa trong dự án BangTyGiaE360, được sắp xếp theo mức độ ưu tiên.

---

## 🔥 **CRITICAL PRIORITY** - Cần sửa ngay lập tức

### Issue #1: Null Safety Violation
**File:** `lib/main.dart`  
**Line:** ~199  
**Vấn đề:**
```dart
if (data.isEmpty) { // ❌ data có thể null, gọi .isEmpty sẽ crash app
```

**Impact:** App crash khi load data lần đầu
**Fix:** Thêm null check trước khi gọi .isEmpty
```dart
if (data == null || data.isEmpty) {
```

---

### Issue #2: Memory Leak - Socket không được dispose
**File:** `lib/main.dart`  
**Line:** dispose method  
**Vấn đề:** Socket connection không được đóng khi widget dispose

**Impact:** Memory leak, app chậm dần theo thời gian
**Fix:** Thêm socket cleanup trong dispose()
```dart
@override
void dispose() {
  _timer?.cancel();
  _socket?.close();
  _socket = null;
  super.dispose();
}
```

---

### Issue #3: Missing Error Handling trong JSON parsing
**File:** `lib/storage/storageShare.dart`  
**Line:** ~37  
**Vấn đề:**
```dart
List<dynamic> parentDataList = jsonDecode(parentDataJson); // Có thể crash
```

**Impact:** App crash khi data corrupted
**Fix:** Wrap trong try-catch

---

### Issue #4: Double setState() calls
**File:** `lib/main.dart`  
**Line:** ~85, ~118  
**Vấn đề:** Gọi setState() không cần thiết hoặc multiple times

**Impact:** Performance issue, unnecessary rebuilds
**Fix:** Consolidate setState calls

---

## ⚠️ **HIGH PRIORITY** - Sửa trong tuần này

### Issue #5: Redundant SnackBar Code
**File:** `lib/main.dart`  
**Multiple locations**  
**Vấn đề:** Code duplicate cho việc show/hide SnackBar

**Impact:** Code bloat, khó maintain
**Fix:** Tạo helper method `_showSnackBar(String message)`

---

### Issue #6: Missing Input Validation
**File:** `lib/widget/homePage/bangtygia.dart`  
**Vấn đề:** User input không được validate đúng cách

**Impact:** Security risk, data integrity issues
**Fix:** Thêm proper validation cho tất cả inputs

---

### Issue #7: Test File Outdated
**File:** `test/widget_test.dart`  
**Vấn đề:** Test không match với app logic hiện tại

**Impact:** False test results
**Fix:** Update test để match với actual app behavior

---

### Issue #8: Hardcoded Configuration
**File:** `lib/main.dart`  
**Line:** ~195-203  
**Vấn đề:** Hardcode default values cho WiFi config

**Impact:** Security risk, không flexible
**Fix:** Move to configuration file hoặc constants

---

## 🔧 **MEDIUM PRIORITY** - Cải thiện trong tháng này

### Issue #9: No Loading States
**Vấn đề:** Không có loading indicators khi thực hiện async operations

**Impact:** Poor UX
**Fix:** Thêm loading states cho connect, save, update

---

### Issue #10: Poor State Management
**Vấn đề:** Quá nhiều state trong một widget, khó manage

**Impact:** Code complexity, bugs
**Fix:** Implement Provider/Riverpod pattern

---

### Issue #11: Missing Error Recovery
**Vấn đề:** App không recover từ errors một cách graceful

**Impact:** Poor UX khi có lỗi
**Fix:** Implement error boundary và retry mechanisms

---

### Issue #12: Asset Optimization
**File:** `assets/` folder  
**Vấn đề:** Images không được optimize cho mobile

**Impact:** App size lớn, slow loading
**Fix:** Compress và optimize images

---

## 💡 **LOW PRIORITY** - Cải thiện dài hạn

### Issue #13: No Offline Support
**Vấn đề:** App cần internet connection để hoạt động

**Impact:** Limited usability
**Fix:** Implement local database với sync capability

---

### Issue #14: Missing Analytics
**Vấn đề:** Không track user behavior và crashes

**Impact:** Khó debug production issues
**Fix:** Implement Firebase Analytics và Crashlytics

---

### Issue #15: No Internationalization
**Vấn đề:** Chỉ support tiếng Việt

**Impact:** Limited market reach
**Fix:** Implement i18n với multiple languages

---

## 📊 **PROGRESS TRACKING**

### Status Legend:
- 🔴 **Not Started** - Chưa bắt đầu
- 🟡 **In Progress** - Đang thực hiện
- 🟢 **Completed** - Đã hoàn thành
- ✅ **Tested** - Đã test và verify

### Critical Issues:
- [ ] 🔴 Issue #1: Null Safety Violation
- [ ] 🔴 Issue #2: Memory Leak - Socket dispose
- [ ] 🔴 Issue #3: JSON parsing error handling
- [ ] 🔴 Issue #4: Double setState calls

### High Priority Issues:
- [ ] 🔴 Issue #5: SnackBar code duplication
- [ ] 🔴 Issue #6: Input validation
- [ ] 🔴 Issue #7: Test file update
- [ ] 🔴 Issue #8: Hardcoded configuration

### Medium Priority Issues:
- [ ] 🔴 Issue #9: Loading states
- [ ] 🔴 Issue #10: State management
- [ ] 🔴 Issue #11: Error recovery
- [ ] 🔴 Issue #12: Asset optimization

### Low Priority Issues:
- [ ] 🔴 Issue #13: Offline support
- [ ] 🔴 Issue #14: Analytics
- [ ] 🔴 Issue #15: Internationalization

---

## 🎯 **IMPLEMENTATION PLAN**

### Phase 1: Critical Fixes (2-3 days)
1. Fix null safety issues
2. Implement proper disposal
3. Add error handling
4. Clean up setState calls

### Phase 2: High Priority (1 week)
1. Refactor SnackBar code
2. Add input validation
3. Update tests
4. Move hardcoded values

### Phase 3: Medium Priority (2-3 weeks)
1. Add loading states
2. Implement better state management
3. Add error recovery
4. Optimize assets

### Phase 4: Low Priority (1-2 months)
1. Offline support
2. Analytics integration
3. Internationalization

---

## 📝 **NOTES**

- Tất cả changes phải được test trước khi merge
- Mỗi fix nên được commit riêng với clear message
- Performance impact phải được đánh giá cho mỗi change
- Documentation cần được update sau mỗi major change

---

**Created:** October 21, 2025  
**Author:** Development Team  
**Last Updated:** October 21, 2025