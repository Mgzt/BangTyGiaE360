import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SharedPreferencesService {
  late SharedPreferences _prefs;
  static const MAX_LINE = 20;
  SharedPreferencesService() {
    _initPreferences();
  }

  Future<void> _initPreferences() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<String?> getValueByKey(String key) async {
    await _initPreferences();
    return _prefs.getString(key);
  }

  Future<void> addData(String key, String value) async {
    await _prefs.setString(key, value);
  }

  Future<void> updateData(String key, String value) async {
    if (_prefs.containsKey(key)) {
      await _prefs.setString(key, value);
    } else {
      // Handle the case when the key does not exist
    }
  }

  Future<void> deleteData(String key) async {
    if (_prefs.containsKey(key)) {
      await _prefs.remove(key);
    } else {
      // Handle the case when the key does not exist
    }
  }

  /// Ma trận
  static const String keyParentData = 'table_data';
  
  Future<List<List<String>>> getParentData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? parentDataJson = prefs.getString(keyParentData);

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
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String parentDataJson = jsonEncode(parentData);
    await prefs.setString(keyParentData, parentDataJson);
  }
}
