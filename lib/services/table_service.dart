import '../state/app_state_manager.dart';
import '../services/socket_service.dart';

/// Service to handle table data operations
class TableService {
  final AppStateManager _stateManager;
  final SocketService _socketService;
  
  TableService(this._stateManager, this._socketService);
  
  /// Submit table data to device
  Future<bool> submitTableData() async {
    if (!_stateManager.connected) {
      return false;
    }
    
    final tableData = _stateManager.dataTable;
    final tableLine = _stateManager.tableLine;
    
    if (tableData == null || tableLine == null) {
      return false;
    }
    
    _stateManager.setUpdating(true);
    
    try {
      // Save table data to storage first
      await _stateManager.saveTableDataToStorage();
      
      // Send table data to device
      _socketService.sendTableData(tableData, tableLine);
      
      return true;
    } catch (e) {
      print('Error submitting table data: $e');
      return false;
    } finally {
      _stateManager.setUpdating(false);
    }
  }
  
  /// Update table data at specific position
  void updateTableCell(int row, int column, String value) {
    final currentData = _stateManager.dataTable;
    if (currentData == null || 
        row >= currentData.length || 
        column >= currentData[row].length) {
      return;
    }
    
    // Create a copy of the data to maintain immutability
    final newData = List<List<String>>.from(
      currentData.map((row) => List<String>.from(row))
    );
    
    newData[row][column] = value;
    _stateManager.updateTableData(newData);
  }
  
  /// Update entire table data
  void updateTableData(List<List<String>> newData) {
    _stateManager.updateTableData(newData);
  }
  
  /// Get table data
  List<List<String>>? getTableData() {
    return _stateManager.dataTable;
  }
  
  /// Initialize table data with default values
  void initializeTableData(int rows, int columns) {
    final tableData = List<List<String>>.generate(
      rows, 
      (i) => List<String>.filled(columns, ''),
    );
    
    _stateManager.updateTableData(tableData);
  }
  
  /// Clear table data
  void clearTableData() {
    final currentData = _stateManager.dataTable;
    if (currentData == null) return;
    
    final clearedData = List<List<String>>.from(
      currentData.map((row) => List<String>.filled(row.length, ''))
    );
    
    _stateManager.updateTableData(clearedData);
  }
  
  /// Validate table data
  bool validateTableData() {
    final tableData = _stateManager.dataTable;
    final maxLines = int.tryParse(_stateManager.tableLine ?? '0') ?? 0;
    
    if (tableData == null || maxLines <= 0) {
      return false;
    }
    
    // Check if we have data for the specified number of lines
    for (int i = 0; i < maxLines && i < tableData.length; i++) {
      final row = tableData[i];
      // Check if essential columns (1 and 2) have data
      if (row.length < 3 || (row[1].isEmpty && row[2].isEmpty)) {
        return false;
      }
    }
    
    return true;
  }
  
  /// Get table data summary
  Map<String, dynamic> getTableDataSummary() {
    final tableData = _stateManager.dataTable;
    final maxLines = int.tryParse(_stateManager.tableLine ?? '0') ?? 0;
    
    if (tableData == null) {
      return {
        'totalRows': 0,
        'activeRows': 0,
        'emptyRows': 0,
        'maxLines': maxLines,
      };
    }
    
    int activeRows = 0;
    int emptyRows = 0;
    
    for (int i = 0; i < tableData.length; i++) {
      final row = tableData[i];
      if (i < maxLines) {
        if (row.length >= 3 && (row[1].isNotEmpty || row[2].isNotEmpty)) {
          activeRows++;
        } else {
          emptyRows++;
        }
      }
    }
    
    return {
      'totalRows': tableData.length,
      'activeRows': activeRows,
      'emptyRows': emptyRows,
      'maxLines': maxLines,
    };
  }
}