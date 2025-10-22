import 'dart:io';
import 'package:flutter/foundation.dart';
import '../models/app_state.dart';
import '../storage/mockStorageShare.dart';
import '../constants/app_constants.dart';

/// State manager using ChangeNotifier for better state management
class AppStateManager extends ChangeNotifier {
  AppState _state = AppState();
  late SharedPreferencesService _sharedPreferencesService;
  
  AppState get state => _state;
  
  // Getters for individual state properties
  bool get connected => _state.connected;
  Socket? get socket => _state.socket;
  bool get isConnecting => _state.isConnecting;
  bool get isSaving => _state.isSaving;
  bool get isResetting => _state.isResetting;
  bool get isUpdating => _state.isUpdating;
  bool get loadingData => _state.loadingData;
  bool get pageTopage => _state.pageTopage;
  String? get ipv4 => _state.ipv4;
  String? get port => _state.port;
  String? get ssid => _state.ssid;
  String? get password => _state.password;
  String? get timeDisplay => _state.timeDisplay;
  String? get timeFont => _state.timeFont;
  String? get tableLine => _state.tableLine;
  String? get tableFont => _state.tableFont;
  List<List<String>>? get dataTable => _state.dataTable;
  
  /// Initialize the state manager
  void initialize() {
    _sharedPreferencesService = SharedPreferencesService();
    loadDataFromStorage();
  }
  
  /// Update state and notify listeners
  void _updateState(AppState newState) {
    _state = newState;
    notifyListeners();
  }
  
  /// Connection state methods
  void setConnecting(bool isConnecting) {
    _updateState(_state.copyWith(isConnecting: isConnecting));
  }
  
  void setConnected(bool connected, [Socket? socket]) {
    _updateState(_state.copyWith(
      connected: connected,
      socket: socket,
      isConnecting: false,
    ));
  }
  
  void disconnectSocket() {
    _state.socket?.close();
    _updateState(_state.copyWith(
      connected: false,
      socket: null,
    ));
  }
  
  /// Loading state methods
  void setSaving(bool isSaving) {
    _updateState(_state.copyWith(isSaving: isSaving));
  }
  
  void setResetting(bool isResetting) {
    _updateState(_state.copyWith(isResetting: isResetting));
  }
  
  void setUpdating(bool isUpdating) {
    _updateState(_state.copyWith(isUpdating: isUpdating));
  }
  
  void setLoadingData(bool loadingData) {
    _updateState(_state.copyWith(loadingData: loadingData));
  }
  
  /// UI state methods
  void togglePage() {
    _updateState(_state.copyWith(pageTopage: !_state.pageTopage));
  }
  
  void setPageTopage(bool pageTopage) {
    _updateState(_state.copyWith(pageTopage: pageTopage));
  }
  
  /// Configuration data methods
  void updateConfiguration({
    String? ipv4,
    String? port,
    String? ssid,
    String? password,
    String? timeDisplay,
    String? timeFont,
    String? tableLine,
    String? tableFont,
  }) {
    _updateState(_state.copyWith(
      ipv4: ipv4,
      port: port,
      ssid: ssid,
      password: password,
      timeDisplay: timeDisplay,
      timeFont: timeFont,
      tableLine: tableLine,
      tableFont: tableFont,
    ));
  }
  
  /// Table data methods
  void updateTableData(List<List<String>>? dataTable) {
    _updateState(_state.copyWith(dataTable: dataTable));
  }
  
  /// Load data from storage
  Future<void> loadDataFromStorage() async {
    try {
      setLoadingData(true);
      
      final ipv4 = await _sharedPreferencesService.getValueByKey(AppConstants.KEY_IPV4);
      final port = await _sharedPreferencesService.getValueByKey(AppConstants.KEY_PORT);
      final ssid = await _sharedPreferencesService.getValueByKey(AppConstants.KEY_SSID);
      final password = await _sharedPreferencesService.getValueByKey(AppConstants.KEY_PASSWD);
      final timeDisplay = await _sharedPreferencesService.getValueByKey(AppConstants.KEY_TIME_DISPLAY);
      final timeFont = await _sharedPreferencesService.getValueByKey(AppConstants.KEY_TIME_FONT);
      final tableLine = await _sharedPreferencesService.getValueByKey(AppConstants.KEY_TABLE_LINE);
      final tableFont = await _sharedPreferencesService.getValueByKey(AppConstants.KEY_TABLE_FONT);
      final dataTable = await _sharedPreferencesService.getParentData();
      
      updateConfiguration(
        ipv4: ipv4 ?? AppConstants.DEFAULT_IPV4,
        port: port ?? AppConstants.DEFAULT_PORT,
        ssid: ssid ?? AppConstants.DEFAULT_SSID,
        password: password ?? AppConstants.DEFAULT_PASSWORD,
        timeDisplay: timeDisplay ?? AppConstants.DEFAULT_TIME_DISPLAY,
        timeFont: timeFont ?? AppConstants.DEFAULT_TIME_FONT,
        tableLine: tableLine ?? AppConstants.DEFAULT_TABLE_LINE,
        tableFont: tableFont ?? AppConstants.DEFAULT_TABLE_FONT,
      );
      
      updateTableData(dataTable);
    } catch (e) {
      debugPrint('Error loading data from storage: $e');
    } finally {
      setLoadingData(false);
    }
  }
  
  /// Save data to storage
  Future<void> saveConfigurationToStorage() async {
    try {
      await _sharedPreferencesService.updateData(AppConstants.KEY_IPV4, _state.ipv4 ?? AppConstants.DEFAULT_IPV4);
      await _sharedPreferencesService.updateData(AppConstants.KEY_PORT, _state.port ?? AppConstants.DEFAULT_PORT);
      await _sharedPreferencesService.updateData(AppConstants.KEY_SSID, _state.ssid ?? AppConstants.DEFAULT_SSID);
      await _sharedPreferencesService.updateData(AppConstants.KEY_PASSWD, _state.password ?? AppConstants.DEFAULT_PASSWORD);
      await _sharedPreferencesService.updateData(AppConstants.KEY_TIME_DISPLAY, _state.timeDisplay ?? AppConstants.DEFAULT_TIME_DISPLAY);
      await _sharedPreferencesService.updateData(AppConstants.KEY_TIME_FONT, _state.timeFont ?? AppConstants.DEFAULT_TIME_FONT);
      await _sharedPreferencesService.updateData(AppConstants.KEY_TABLE_LINE, _state.tableLine ?? AppConstants.DEFAULT_TABLE_LINE);
      await _sharedPreferencesService.updateData(AppConstants.KEY_TABLE_FONT, _state.tableFont ?? AppConstants.DEFAULT_TABLE_FONT);
    } catch (e) {
      debugPrint('Error saving configuration to storage: $e');
      rethrow;
    }
  }
  
  /// Save table data to storage
  Future<void> saveTableDataToStorage() async {
    try {
      if (_state.dataTable != null) {
        await _sharedPreferencesService.saveParentData(_state.dataTable!);
      }
    } catch (e) {
      debugPrint('Error saving table data to storage: $e');
      rethrow;
    }
  }
  
  /// Reset to default configuration
  Future<void> resetToDefaults() async {
    try {
      updateConfiguration(
        ipv4: AppConstants.DEFAULT_IPV4,
        port: AppConstants.DEFAULT_PORT,
        ssid: AppConstants.DEFAULT_SSID,
        password: AppConstants.DEFAULT_PASSWORD,
        timeDisplay: AppConstants.DEFAULT_TIME_DISPLAY,
        timeFont: AppConstants.DEFAULT_TIME_FONT,
        tableLine: AppConstants.DEFAULT_TABLE_LINE,
        tableFont: AppConstants.DEFAULT_TABLE_FONT,
      );
      
      await saveConfigurationToStorage();
    } catch (e) {
      debugPrint('Error resetting to defaults: $e');
      rethrow;
    }
  }
  
  @override
  void dispose() {
    disconnectSocket();
    super.dispose();
  }
}