import 'package:bangtygia/pages/configPage.dart';
import 'package:bangtygia/pages/homePage.dart';
import 'package:flutter/material.dart';
import './setup.dart' as Setup;
import '../storage/mockStorageShare.dart';
import 'constants/app_constants.dart';
import 'dart:io';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
// --------------------------- SOCKET --------------------
  bool connected = false;
  Socket? _socket;
  
  // --------------------------- LOADING STATES --------------------
  bool isConnecting = false;
  bool isSaving = false;
  bool isResetting = false;
  bool isUpdating = false;
  void connectToDevice() {
    if (connected) {
      _showSnackBar("Ngắt kết nối .... ");
      _disconnectFromServer();
    } else {
      _showSnackBar("Đang kết nối .... ", duration: const Duration(seconds: 5));

      _connectToServer();
    }
  }

  void UpdateToDevice() {
    Onsubmit_TABLE();
    print("Update");
  }

  void _connectToServer() async {
    if (connected || isConnecting) return;

    setState(() {
      isConnecting = true;
    });

    try {
      _socket = await Socket.connect(IPV4!, int.parse(PORT!))
          .timeout(const Duration(seconds: 5));
      _socket?.listen((data) {
        // Handle received data here (if needed)
      }, onDone: () {
        setState(() {
          connected = false;
        });
        print('Disconnected from server');
      }, onError: (error) {
        print('Socket error: $error');
        _showSnackBar("Kết nối thất bại ! ");
      });

      setState(() {
        connected = true;
        isConnecting = false;
      });
      print('Connected to server');
      _showSnackBar("Kết nối thành công ! ");
    } catch (e) {
      print('Error connecting to socket: $e');
      setState(() {
        connected = false;
        isConnecting = false;
      });
      _showSnackBar("Kết nối thất bại ! ");
    }
  }

  void _disconnectFromServer() {
    if (_socket != null) {
      _socket?.close();
      setState(() {
        connected = false;
        _socket = null;
      });
      print('Disconnected from server');
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Ngắt kết nối thành công ! "),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  void HANDLE_TEST(BuildContext context) async {
    if (connected) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Đang kiểm tra LED ... "),
          duration: Duration(seconds: 2),
        ),
      );
      _socket?.writeln('TEST');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Chưa kết nối với thiết bị !"),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void HANDLE_SCAN(BuildContext context) async {
    if (connected) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Tính năng sẽ được cập nhật sau !"),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Chưa kết nối với thiết bị !"),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void HANDLE_SAVE(BuildContext context) async {
    if (!connected) {
      _showSnackBar("Chưa kết nối với thiết bị !");
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      // Simulate save operation
      await Future.delayed(const Duration(seconds: 1));
      _showSnackBar("Cập nhật thành công !");
    } catch (e) {
      _showSnackBar("Lỗi cập nhật: $e");
    } finally {
      setState(() {
        isSaving = false;
      });
    }
  }

  //-----------------------------  DISPLAY --------------
  bool loadingData = false;

  bool pageTopage = true;
  void ConfigToPage() {
    // print("ConfigPage");
    if (pageTopage) {
      pageTopage = false;
    } else {
      pageTopage = true;
    }
    _readDataAllStorage();

    /// KHI ẤN NHẦM BẢNG TỶ GIÁ THÌ TỰ RESET LẠI THÀNH CŨ
  }

//----------------- INIT ------------------------
  @override
  void initState() {
    super.initState();
    _sharedPreferencesService = SharedPreferencesService();
    _readDataAllStorage();
  }

  @override
  void dispose() {
    _socket?.close();
    _socket = null;
    super.dispose();
  }

  // Helper method to show SnackBar messages
  void _showSnackBar(String message, {Duration? duration}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: duration ?? const Duration(seconds: 2),
        ),
      );
  }

//---------------------------------- STORAGE ------------------
  ///CONFIG
  late SharedPreferencesService _sharedPreferencesService;
  String? IPV4;
  String? PORT;
  String? SSID;
  String? PASSWD;
  bool? TIME_DISPLAY;
  bool? TIME_FONT;
  String? TABLE_LINE;
  bool? TABLE_FONT;

  void _readDataAllStorage() async {
    IPV4 = await _readDataStorage(AppConstants.KEY_IPV4);
    PORT = await _readDataStorage(AppConstants.KEY_PORT);
    SSID = await _readDataStorage(AppConstants.KEY_SSID);
    PASSWD = await _readDataStorage(AppConstants.KEY_PASSWD);
    String? timeDisplayString = await _readDataStorage(AppConstants.KEY_TIME_DISPLAY);
    String? timeFontString = await _readDataStorage(AppConstants.KEY_TIME_FONT);
    TABLE_LINE = await _readDataStorage(AppConstants.KEY_TABLE_LINE);
    String? tableFontString = await _readDataStorage(AppConstants.KEY_TABLE_FONT);
    TIME_DISPLAY = (timeDisplayString == AppConstants.BOOL_TRUE);
    TIME_FONT = (timeFontString == AppConstants.FONT_TYPE_3X4);
    TABLE_FONT = (tableFontString == AppConstants.FONT_TYPE_3X4);
    data_table = await _readDataTableAllStorage();

    if (data_table != null) {
      loadingData = true;
      setState(() {});
    }
  }

  Future<String?> _readDataStorage(String key) async {
    String? data = await _sharedPreferencesService.getValueByKey(key);
    if (data == null || data.isEmpty) {
    String value = AppConstants.getDefaultValue(key);

    _sharedPreferencesService.updateData(key, value);
    String? updatedata = await _sharedPreferencesService.getValueByKey(key);
    return updatedata;
  } else {
    return data;
  }
  }

  Future<void> OnSubmit_CONFIG(List<String> strings) async {
    setState(() {
      isSaving = true;
    });

    try {
      print(strings);
      String? ssidStorage =
          await _sharedPreferencesService.getValueByKey('SSID');
      String? passwdStorage =
          await _sharedPreferencesService.getValueByKey('PASSWD');
      String? timeDisplayStorage =
          await _sharedPreferencesService.getValueByKey('TIME_DISPLAY');
      String? timeFontStorage =
          await _sharedPreferencesService.getValueByKey('TIME_FONT');
      String? tableLineStorage =
          await _sharedPreferencesService.getValueByKey('TABLE_LINE');
      String? tableFontStorage =
          await _sharedPreferencesService.getValueByKey('TABLE_FONT');

      if ((ssidStorage != strings[0] || passwdStorage != strings[1]) &&
          (timeDisplayStorage != strings[2] ||
              timeFontStorage != strings[3] ||
              tableLineStorage != strings[4] ||
              tableFontStorage != strings[5])) {
        String cmdWifiname = 'WFNAME(${strings[0]})';
        String cmdWifipass = 'WFPASS(${strings[1]})';
        String cmdWifi = cmdWifiname + cmdWifipass;
        String cmdConfig =
            'CONFIG(${strings[2] == 'false' ? '0' : '1'},${strings[3] == '5x7' ? '1' : '0'},${strings[5] == '5x7' ? '1' : '0'},${strings[4]})';
        String cmdWifiConfig = cmdWifi + cmdConfig;
        _socket?.writeln(cmdWifiConfig);
        print("send wifi + config");
      } else if (ssidStorage != strings[0] || passwdStorage != strings[1]) {
        String cmdWifiname = 'WFNAME(${strings[0]})';
        String cmdWifipass = 'WFPASS(${strings[1]})';
        String cmdWifi = cmdWifiname + cmdWifipass;
        _socket?.writeln(cmdWifi);
        print("send wifi ");
      } else if (timeDisplayStorage != strings[2] ||
          timeFontStorage != strings[3] ||
          tableLineStorage != strings[4] ||
          tableFontStorage != strings[5]) {
        String cmdConfig =
            'CONFIG(${strings[2] == 'false' ? '0' : '1'},${strings[3] == '5x7' ? '1' : '0'},${strings[5] == '5x7' ? '1' : '0'},${strings[4]})';
        _socket?.writeln(cmdConfig);
        print("send config");
      } else {
        String cmdConfig =
            'CONFIG(${strings[2] == 'false' ? '0' : '1'},${strings[3] == '5x7' ? '1' : '0'},${strings[5] == '5x7' ? '1' : '0'},${strings[4]})';
        _socket?.writeln(cmdConfig);
        print("send config");
      }
      await _sharedPreferencesService.updateData('SSID', strings[0]);
      await _sharedPreferencesService.updateData('PASSWD', strings[1]);
      await _sharedPreferencesService.updateData('TIME_DISPLAY', strings[2]);
      await _sharedPreferencesService.updateData('TIME_FONT', strings[3]);
      await _sharedPreferencesService.updateData('TABLE_LINE', strings[4]);
      await _sharedPreferencesService.updateData('TABLE_FONT', strings[5]);

      List<List<String>>? dataTableRead = await _readDataTableAllStorage();
      if (dataTableRead != null) {
        for (int i = 0; i < dataTableRead.length; i++) {
          if (i >= int.parse(TABLE_LINE ?? '0')) {
            dataTableRead[i] = ['', '', ''];
          }
        }
      }
      await _sharedPreferencesService.saveParentData(dataTableRead!);
      // print(data_table_read);
      _readDataAllStorage();
      setState(() {});

      _showSnackBar("Đã lưu cấu hình thiết bị !");
    } catch (e) {
      _showSnackBar("Lỗi lưu cấu hình: $e");
    } finally {
      setState(() {
        isSaving = false;
      });
    }
  }

  Future<void> Reset_CONFIG() async {
    if (!connected) {
      _showSnackBar("Chưa kết nối thiết bị");
      return;
    }

    setState(() {
      isResetting = true;
    });

    try {
      _showSnackBar("Reset cấu hình mặc định thiết bị...", duration: const Duration(seconds: 3));
      _socket?.writeln('RESET');

      /// Reset to default configuration
      await _sharedPreferencesService.updateData(AppConstants.KEY_IPV4, AppConstants.DEFAULT_IPV4);
      await _sharedPreferencesService.updateData(AppConstants.KEY_PORT, AppConstants.DEFAULT_PORT);
      await _sharedPreferencesService.updateData(AppConstants.KEY_SSID, AppConstants.DEFAULT_SSID);
      await _sharedPreferencesService.updateData(AppConstants.KEY_PASSWD, AppConstants.DEFAULT_PASSWORD);
      await _sharedPreferencesService.updateData(AppConstants.KEY_TIME_DISPLAY, AppConstants.DEFAULT_TIME_DISPLAY);
      await _sharedPreferencesService.updateData(AppConstants.KEY_TIME_FONT, AppConstants.DEFAULT_TIME_FONT);
      await _sharedPreferencesService.updateData(AppConstants.KEY_TABLE_LINE, AppConstants.DEFAULT_TABLE_LINE);
      await _sharedPreferencesService.updateData(AppConstants.KEY_TABLE_FONT, AppConstants.DEFAULT_TABLE_FONT);
      _readDataAllStorage();
      setState(() {});
      
      _showSnackBar("Reset cấu hình thành công!");
    } catch (e) {
      _showSnackBar("Lỗi reset cấu hình: $e");
    } finally {
      setState(() {
        isResetting = false;
      });
    }
  }

  ///BANG TY GIA
  List<List<String>>? data_table;
  Future<List<List<String>>?> _readDataTableAllStorage() async {
    return await _sharedPreferencesService.getParentData();
    // print(data_table);
  }

  void OnChange_table(List<List<String>> dataTableChange) {
    data_table = dataTableChange;
    // print(data_table);
  }

  void Onsubmit_TABLE() async {
    if (!connected) {
      _showSnackBar("Chưa kết nối với thiết bị !");
      return;
    }

    setState(() {
      isUpdating = true;
    });

    try {
      //  print(data_table);
      await _sharedPreferencesService.saveParentData(data_table!);

      ///----------------------- TIME BANG TY GIA ---------------
      String cmdTime = 'TIME(';
      var now = DateTime.now();

      // Lấy giờ, phút, giây và chuyển thành 2 chữ số nếu cần
      String gio = now.hour.toString().padLeft(2, '0');
      String phut = now.minute.toString().padLeft(2, '0');
      String giay = now.second.toString().padLeft(2, '0');

      // Lấy ngày, tháng, năm và chuyển thành 2 chữ số nếu cần
      String ngay = now.day.toString().padLeft(2, '0');
      String thang = now.month.toString().padLeft(2, '0');
      String nam = now.year.toString().substring(2); // Chỉ lấy 2 chữ số cuối

      // Lấy thứ trong tuần (1: Thứ Hai, 2: Thứ Ba, ..., 7: Chủ Nhật) và chuyển thành 2 chữ số nếu cần
      // Chú ý: Đổi số 7 thành 0 (Chủ Nhật)
      int thu = now.weekday + 1;
      String thuChuoi = thu.toString();
      cmdTime += '$gio:$phut:$giay $thuChuoi-$ngay-$thang-$nam,';

      ///----------------------- DATA BANG TY GIA ---------------
      String? tableLineStorage =
          await _sharedPreferencesService.getValueByKey('TABLE_LINE');
      int lineMax = int.parse(tableLineStorage ?? '0');
      //print(line_MAX);
      String cmdData = 'DATA(';
      for (int i = 0; i < lineMax; i++) {
        for (int j = 1; j < 3; j++) {
          cmdData += data_table![i][j];
          cmdData += ',';
        }
        if (i == (lineMax - 1)) {
          cmdData =
              cmdData.replaceRange(cmdData.length - 1, cmdData.length, ')');
        }
      }

      String cmdFinal = cmdTime + cmdData;
      //print(cmd_data);
      print(cmdFinal);
      _socket?.writeln(cmdFinal);
      _readDataAllStorage();
      setState(() {});
      
      _showSnackBar("Đã cập nhật !");
    } catch (e) {
      _showSnackBar("Lỗi cập nhật: $e");
    } finally {
      setState(() {
        isUpdating = false;
      });
    }
  }

  //----------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    if (loadingData) {
      return Scaffold(
        resizeToAvoidBottomInset: true,
        body: Container(
          color: Setup.ColorConst.primaryColor,
          child: pageTopage
              ? homePage(
                  HANDLE_TEST: HANDLE_TEST,
                  HANDLE_SCAN: HANDLE_SCAN,
                  HANDLE_SAVE: HANDLE_SAVE,
                  isConnected: connected,
                  OnSubmit_change: OnChange_table,
                  OnSubmit_TABLE: Onsubmit_TABLE,
                  data_table: data_table!,
                  numberLine: int.parse(TABLE_LINE ?? '0'),
                )
              : Configpage(
                  RESET_CONFIG: Reset_CONFIG,
                  OnSubmit_CONFIG: OnSubmit_CONFIG,
                  IPV4: IPV4,
                  SSID: SSID,
                  PORT: PORT,
                  PASSWD: PASSWD,
                  TIME_DISPLAY: TIME_DISPLAY,
                  TIME_FONT: TIME_FONT,
                  TABLE_LINE: TABLE_LINE,
                  TABLE_FONT: TABLE_FONT,
                ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: Icon(pageTopage ? Icons.settings : Icons.home),
                        title: const Text('Config'),
                        onTap: () {
                          Navigator.pop(context);
                          ConfigToPage();
                        },
                      ),
                      ListTile(
                        leading: isConnecting 
                          ? const CircularProgressIndicator() 
                          : Icon(connected ? Icons.sensors_off : Icons.sensors),
                        title: Text(isConnecting 
                          ? 'Đang kết nối...' 
                          : (connected ? 'Ngắt kết nối' : 'Kết nối')),
                        onTap: isConnecting ? null : () {
                          Navigator.pop(context);
                          connectToDevice();
                        },
                      ),
                      ListTile(
                        leading: isUpdating 
                          ? const CircularProgressIndicator() 
                          : const Icon(Icons.update),
                        title: Text(isUpdating 
                          ? 'Đang cập nhật...' 
                          : 'Cập nhật dữ liệu'),
                        onTap: isUpdating ? null : () {
                          Navigator.pop(context);
                          UpdateToDevice();
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
          child: const Icon(Icons.menu),
        ),
      );
    } else {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
  }


}
