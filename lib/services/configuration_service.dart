import '../state/app_state_manager.dart';
import '../services/socket_service.dart';

/// Service to handle configuration operations
class ConfigurationService {
  final AppStateManager _stateManager;
  final SocketService _socketService;
  
  ConfigurationService(this._stateManager, this._socketService);
  
  /// Submit configuration changes
  Future<bool> submitConfiguration(List<String> configData) async {
    if (configData.length < 6) {
      throw ArgumentError('Configuration data must contain at least 6 elements');
    }
    
    _stateManager.setSaving(true);
    
    try {
      // Get current configuration
      final currentSsid = _stateManager.ssid;
      final currentPassword = _stateManager.password;
      final currentTimeDisplay = _stateManager.timeDisplay;
      final currentTimeFont = _stateManager.timeFont;
      final currentTableLine = _stateManager.tableLine;
      final currentTableFont = _stateManager.tableFont;
      
      final newSsid = configData[0];
      final newPassword = configData[1];
      final newTimeDisplay = configData[2];
      final newTimeFont = configData[3];
      final newTableLine = configData[4];
      final newTableFont = configData[5];
      
      // Determine what needs to be sent to the device
      final wifiChanged = currentSsid != newSsid || currentPassword != newPassword;
      final configChanged = currentTimeDisplay != newTimeDisplay ||
          currentTimeFont != newTimeFont ||
          currentTableLine != newTableLine ||
          currentTableFont != newTableFont;
      
      // Send commands to device if connected
      if (_stateManager.connected) {
        if (wifiChanged && configChanged) {
          // Send both WiFi and config
          _socketService.sendWiFiConfig(newSsid, newPassword);
          _socketService.sendDisplayConfig(
            timeDisplay: newTimeDisplay != 'false',
            timeFont5x7: newTimeFont == '5x7',
            tableFont5x7: newTableFont == '5x7',
            tableLine: newTableLine,
          );
        } else if (wifiChanged) {
          // Send only WiFi
          _socketService.sendWiFiConfig(newSsid, newPassword);
        } else if (configChanged) {
          // Send only config
          _socketService.sendDisplayConfig(
            timeDisplay: newTimeDisplay != 'false',
            timeFont5x7: newTimeFont == '5x7',
            tableFont5x7: newTableFont == '5x7',
            tableLine: newTableLine,
          );
        }
      }
      
      // Update state
      _stateManager.updateConfiguration(
        ssid: newSsid,
        password: newPassword,
        timeDisplay: newTimeDisplay,
        timeFont: newTimeFont,
        tableLine: newTableLine,
        tableFont: newTableFont,
      );
      
      // Save to storage
      await _stateManager.saveConfigurationToStorage();
      
      // Update table data if line count changed
      if (currentTableLine != newTableLine) {
        await _updateTableDataForNewLineCount(int.parse(newTableLine));
      }
      
      return true;
    } catch (e) {
      print('Error submitting configuration: $e');
      return false;
    } finally {
      _stateManager.setSaving(false);
    }
  }
  
  /// Reset configuration to defaults
  Future<bool> resetConfiguration() async {
    if (!_stateManager.connected) {
      return false;
    }
    
    _stateManager.setResetting(true);
    
    try {
      // Send reset command to device
      _socketService.sendResetCommand();
      
      // Reset state to defaults
      await _stateManager.resetToDefaults();
      
      // Reload data from storage
      await _stateManager.loadDataFromStorage();
      
      return true;
    } catch (e) {
      print('Error resetting configuration: $e');
      return false;
    } finally {
      _stateManager.setResetting(false);
    }
  }
  
  /// Update table data when line count changes
  Future<void> _updateTableDataForNewLineCount(int newLineCount) async {
    final currentTableData = _stateManager.dataTable;
    if (currentTableData == null) return;
    
    // Clear rows beyond the new line count
    for (int i = 0; i < currentTableData.length; i++) {
      if (i >= newLineCount) {
        currentTableData[i] = ['', '', ''];
      }
    }
    
    _stateManager.updateTableData(currentTableData);
    await _stateManager.saveTableDataToStorage();
  }
  
  /// Get current configuration as a list
  List<String> getCurrentConfiguration() {
    return [
      _stateManager.ssid ?? '',
      _stateManager.password ?? '',
      _stateManager.timeDisplay ?? 'true',
      _stateManager.timeFont ?? '8x16',
      _stateManager.tableLine ?? '0',
      _stateManager.tableFont ?? '8x16',
    ];
  }
}