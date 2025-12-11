/// Application constants for BangTyGiaE360
/// Contains all hardcoded values moved from main.dart for better maintainability
library;

class AppConstants {
  // Network Configuration
  static const String DEFAULT_IPV4 = '192.168.4.1';
  static const String DEFAULT_PORT = '80';
  
  // WiFi Configuration
  static const String DEFAULT_SSID = 'BANG TY GIA';
  static const String DEFAULT_PASSWORD = '12345687';
  
  // Display Configuration
  static const String DEFAULT_TIME_DISPLAY = 'true';
  static const String DEFAULT_TIME_FONT = '3x4';
  static const String DEFAULT_TABLE_LINE = '4';
  static const String DEFAULT_TABLE_FONT = '3x4';
  
  // Configuration Keys
  static const String KEY_IPV4 = 'IPV4';
  static const String KEY_PORT = 'PORT';
  static const String KEY_SSID = 'SSID';
  static const String KEY_PASSWD = 'PASSWD';
  static const String KEY_TIME_DISPLAY = 'TIME_DISPLAY';
  static const String KEY_TIME_FONT = 'TIME_FONT';
  static const String KEY_TABLE_LINE = 'TABLE_LINE';
  static const String KEY_TABLE_FONT = 'TABLE_FONT';
  
  // Font Types
  static const String FONT_TYPE_3X4 = '3x4';
  static const String FONT_TYPE_5X7 = '5x7';
  
  // Boolean Values as Strings
  static const String BOOL_TRUE = 'true';
  static const String BOOL_FALSE = 'false';
  
  // Table Configuration
  static const int MAX_TABLE_LINES = 10;
  static const int MIN_TABLE_LINES = 1;
  
  // Network Timeouts
  static const int SOCKET_TIMEOUT_SECONDS = 5;
  static const int SNACKBAR_DURATION_SECONDS = 2;
  static const int SNACKBAR_LONG_DURATION_SECONDS = 5;
  
  // WiFi Validation
  static const int SSID_MIN_LENGTH = 1;
  static const int SSID_MAX_LENGTH = 32;
  static const int PASSWORD_MIN_LENGTH = 8;
  static const int PASSWORD_MAX_LENGTH = 63;
  
  // Helper method to get default value by key
  static String getDefaultValue(String key) {
    switch (key) {
      case KEY_IPV4:
        return DEFAULT_IPV4;
      case KEY_PORT:
        return DEFAULT_PORT;
      case KEY_SSID:
        return DEFAULT_SSID;
      case KEY_PASSWD:
        return DEFAULT_PASSWORD;
      case KEY_TIME_DISPLAY:
        return DEFAULT_TIME_DISPLAY;
      case KEY_TIME_FONT:
        return DEFAULT_TIME_FONT;
      case KEY_TABLE_LINE:
        return DEFAULT_TABLE_LINE;
      case KEY_TABLE_FONT:
        return DEFAULT_TABLE_FONT;
      default:
        return '';
    }
  }
}