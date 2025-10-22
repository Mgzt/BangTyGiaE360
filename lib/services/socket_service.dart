import 'dart:io';
import '../state/app_state_manager.dart';
import '../constants/app_constants.dart';

/// Service to handle socket connections and communication
class SocketService {
  final AppStateManager _stateManager;
  
  SocketService(this._stateManager);
  
  /// Connect to the device
  Future<bool> connectToDevice() async {
    if (_stateManager.connected || _stateManager.isConnecting) {
      return false;
    }
    
    _stateManager.setConnecting(true);
    
    try {
      final socket = await Socket.connect(
        _stateManager.ipv4 ?? AppConstants.DEFAULT_IPV4,
        int.parse(_stateManager.port ?? AppConstants.DEFAULT_PORT),
      ).timeout(const Duration(seconds: 5));
      
      // Set up socket listeners
      socket.listen(
        (data) {
          // Handle received data if needed
        },
        onDone: () {
          _stateManager.setConnected(false);
          print('Disconnected from server');
        },
        onError: (error) {
          print('Socket error: $error');
          _stateManager.setConnected(false);
        },
      );
      
      _stateManager.setConnected(true, socket);
      print('Connected to server');
      return true;
    } catch (e) {
      print('Failed to connect: $e');
      _stateManager.setConnected(false);
      return false;
    }
  }
  
  /// Disconnect from the device
  void disconnectFromDevice() {
    _stateManager.disconnectSocket();
  }
  
  /// Send command to the device
  void sendCommand(String command) {
    if (_stateManager.connected && _stateManager.socket != null) {
      _stateManager.socket!.writeln(command);
      print('Sent command: $command');
    }
  }
  
  /// Send WiFi configuration to device
  void sendWiFiConfig(String ssid, String password) {
    if (!_stateManager.connected) return;
    
    final wifiNameCmd = 'WFNAME($ssid)';
    final wifiPassCmd = 'WFPASS($password)';
    final combinedCmd = wifiNameCmd + wifiPassCmd;
    
    sendCommand(combinedCmd);
  }
  
  /// Send display configuration to device
  void sendDisplayConfig({
    required bool timeDisplay,
    required bool timeFont5x7,
    required bool tableFont5x7,
    required String tableLine,
  }) {
    if (!_stateManager.connected) return;
    
    final configCmd = 'CONFIG(${timeDisplay ? '1' : '0'},${timeFont5x7 ? '1' : '0'},${tableFont5x7 ? '1' : '0'},$tableLine)';
    
    sendCommand(configCmd);
  }
  
  /// Send table data to device
  void sendTableData(List<List<String>> tableData, String tableLine) {
    if (!_stateManager.connected) return;
    
    // Build time command
    final now = DateTime.now();
    final timeCmd = _buildTimeCommand(now);
    
    // Build data command
    final dataCmd = _buildDataCommand(tableData, int.parse(tableLine));
    
    // Send combined command
    final finalCmd = timeCmd + dataCmd;
    sendCommand(finalCmd);
  }
  
  /// Send reset command to device
  void sendResetCommand() {
    if (!_stateManager.connected) return;
    
    sendCommand('RESET');
  }
  
  /// Build time command string
  String _buildTimeCommand(DateTime now) {
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    final second = now.second.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    final month = now.month.toString().padLeft(2, '0');
    final year = now.year.toString().substring(2);
    final weekday = (now.weekday + 1).toString();
    
    return 'TIME($hour:$minute:$second $weekday-$day-$month-$year,';
  }
  
  /// Build data command string
  String _buildDataCommand(List<List<String>> tableData, int maxLines) {
    String dataCmd = 'DATA(';
    
    for (int i = 0; i < maxLines && i < tableData.length; i++) {
      for (int j = 1; j < 3 && j < tableData[i].length; j++) {
        dataCmd += tableData[i][j];
        dataCmd += ',';
      }
      if (i == (maxLines - 1)) {
        dataCmd = dataCmd.replaceRange(dataCmd.length - 1, dataCmd.length, ')');
      }
    }
    
    return dataCmd;
  }
}