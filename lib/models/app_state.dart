import 'dart:io';

/// Application state model to manage global state
class AppState {
  // Connection state
  bool connected;
  Socket? socket;
  
  // Loading states
  bool isConnecting;
  bool isSaving;
  bool isResetting;
  bool isUpdating;
  bool loadingData;
  
  // UI state
  bool pageTopage;
  
  // Configuration data
  String? ipv4;
  String? port;
  String? ssid;
  String? password;
  String? timeDisplay;
  String? timeFont;
  String? tableLine;
  String? tableFont;
  
  // Table data
  List<List<String>>? dataTable;
  
  AppState({
    this.connected = false,
    this.socket,
    this.isConnecting = false,
    this.isSaving = false,
    this.isResetting = false,
    this.isUpdating = false,
    this.loadingData = false,
    this.pageTopage = true,
    this.ipv4,
    this.port,
    this.ssid,
    this.password,
    this.timeDisplay,
    this.timeFont,
    this.tableLine,
    this.tableFont,
    this.dataTable,
  });
  
  AppState copyWith({
    bool? connected,
    Socket? socket,
    bool? isConnecting,
    bool? isSaving,
    bool? isResetting,
    bool? isUpdating,
    bool? loadingData,
    bool? pageTopage,
    String? ipv4,
    String? port,
    String? ssid,
    String? password,
    String? timeDisplay,
    String? timeFont,
    String? tableLine,
    String? tableFont,
    List<List<String>>? dataTable,
  }) {
    return AppState(
      connected: connected ?? this.connected,
      socket: socket ?? this.socket,
      isConnecting: isConnecting ?? this.isConnecting,
      isSaving: isSaving ?? this.isSaving,
      isResetting: isResetting ?? this.isResetting,
      isUpdating: isUpdating ?? this.isUpdating,
      loadingData: loadingData ?? this.loadingData,
      pageTopage: pageTopage ?? this.pageTopage,
      ipv4: ipv4 ?? this.ipv4,
      port: port ?? this.port,
      ssid: ssid ?? this.ssid,
      password: password ?? this.password,
      timeDisplay: timeDisplay ?? this.timeDisplay,
      timeFont: timeFont ?? this.timeFont,
      tableLine: tableLine ?? this.tableLine,
      tableFont: tableFont ?? this.tableFont,
      dataTable: dataTable ?? this.dataTable,
    );
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is AppState &&
      other.connected == connected &&
      other.socket == socket &&
      other.isConnecting == isConnecting &&
      other.isSaving == isSaving &&
      other.isResetting == isResetting &&
      other.isUpdating == isUpdating &&
      other.loadingData == loadingData &&
      other.pageTopage == pageTopage &&
      other.ipv4 == ipv4 &&
      other.port == port &&
      other.ssid == ssid &&
      other.password == password &&
      other.timeDisplay == timeDisplay &&
      other.timeFont == timeFont &&
      other.tableLine == tableLine &&
      other.tableFont == tableFont;
  }
  
  @override
  int get hashCode {
    return connected.hashCode ^
      socket.hashCode ^
      isConnecting.hashCode ^
      isSaving.hashCode ^
      isResetting.hashCode ^
      isUpdating.hashCode ^
      loadingData.hashCode ^
      pageTopage.hashCode ^
      ipv4.hashCode ^
      port.hashCode ^
      ssid.hashCode ^
      password.hashCode ^
      timeDisplay.hashCode ^
      timeFont.hashCode ^
      tableLine.hashCode ^
      tableFont.hashCode;
  }
}