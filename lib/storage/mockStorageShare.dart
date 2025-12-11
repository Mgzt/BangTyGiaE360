import 'dart:convert';

class SharedPreferencesService {
  final Map<String, String> _mockStorage = {};
  static const MAX_LINE = 20;
  
  SharedPreferencesService() {
    _initPreferences();
  }

  Future<void> _initPreferences() async {
    // Mock initialization - no actual SharedPreferences
  }

  Future<String?> getValueByKey(String key) async {
    return _mockStorage[key];
  }

  Future<void> addData(String key, String value) async {
    _mockStorage[key] = value;
  }

  Future<void> updateData(String key, String value) async {
    _mockStorage[key] = value;
  }

  Future<void> deleteData(String key) async {
    _mockStorage.remove(key);
  }

  /// Ma trận
  static const String keyParentData = 'table_data';
  
  Future<List<List<String>>> getParentData() async {
    try {
      String? parentDataJson = _mockStorage[keyParentData];

      if (parentDataJson == null) {
        return _getDefaultTableData();
      }

      List<dynamic> parentDataList = jsonDecode(parentDataJson);
      List<List<String>> parentData =
          parentDataList.map((e) => List<String>.from(e)).toList();
      return parentData;
    } catch (e) {
      print('Error parsing table data: $e');
      return _getDefaultTableData();
    }
  }

  List<List<String>> _getDefaultTableData() {
    return List.generate(MAX_LINE, (index) => ['', '', '']);
  }

  Future<void> saveParentData(List<List<String>> parentData) async {
    String parentDataJson = jsonEncode(parentData);
    _mockStorage[keyParentData] = parentDataJson;
  }
}