import 'package:bangtygia/pages/configPage.dart';
import 'package:bangtygia/pages/homePage.dart';
import 'package:flutter/material.dart';
import './setup.dart' as Setup;
import 'package:animated_floating_buttons/animated_floating_buttons.dart';
import '../storage/storageShare.dart';
import 'constants/app_constants.dart';
import 'dart:io';
import 'package:intl/intl.dart';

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
      _showSnackBar("Đang kết nối .... ", duration: Duration(seconds: 5));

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
          .timeout(Duration(seconds: 5));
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
        SnackBar(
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
        SnackBar(
          content: Text("Đang kiểm tra LED ... "),
          duration: Duration(seconds: 2),
        ),
      );
      _socket?.writeln('TEST');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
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
        SnackBar(
          content: Text("Tính năng sẽ được cập nhật sau !"),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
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
      await Future.delayed(Duration(seconds: 1));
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
    if (pageTopage)
      pageTopage = false;
    else
      pageTopage = true;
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
          duration: duration ?? Duration(seconds: 2),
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
    String? TIME_DISPLAY_STRING = await _readDataStorage(AppConstants.KEY_TIME_DISPLAY);
    String? TIME_FONT_STRING = await _readDataStorage(AppConstants.KEY_TIME_FONT);
    TABLE_LINE = await _readDataStorage(AppConstants.KEY_TABLE_LINE);
    String? TABLE_FONT_STRING = await _readDataStorage(AppConstants.KEY_TABLE_FONT);
    TIME_DISPLAY = (TIME_DISPLAY_STRING == AppConstants.BOOL_TRUE);
    TIME_FONT = (TIME_FONT_STRING == AppConstants.FONT_TYPE_3X4);
    TABLE_FONT = (TABLE_FONT_STRING == AppConstants.FONT_TYPE_3X4);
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
      String? SSID_STORAGE =
          await _sharedPreferencesService.getValueByKey('SSID');
      String? PASSWD_STORAGE =
          await _sharedPreferencesService.getValueByKey('PASSWD');
      String? TIME_DISPLAY_STORAGE =
          await _sharedPreferencesService.getValueByKey('TIME_DISPLAY');
      String? TIME_FONT_STORAGE =
          await _sharedPreferencesService.getValueByKey('TIME_FONT');
      String? TABLE_LINE_STORAGE =
          await _sharedPreferencesService.getValueByKey('TABLE_LINE');
      String? TABLE_FONT_STORAGE =
          await _sharedPreferencesService.getValueByKey('TABLE_FONT');

      if ((SSID_STORAGE != strings[0] || PASSWD_STORAGE != strings[1]) &&
          (TIME_DISPLAY_STORAGE != strings[2] ||
              TIME_FONT_STORAGE != strings[3] ||
              TABLE_LINE_STORAGE != strings[4] ||
              TABLE_FONT_STORAGE != strings[5])) {
        String cmd_WIFINAME = 'WFNAME(${strings[0]})';
        String cmd_WIFIPASS = 'WFPASS(${strings[1]})';
        String cmd_wifi = cmd_WIFINAME + cmd_WIFIPASS;
        String cmd_CONFIG =
            'CONFIG(${strings[2] == 'false' ? '0' : '1'},${strings[3] == '5x7' ? '1' : '0'},${strings[5] == '5x7' ? '1' : '0'},${strings[4]})';
        String cmd_wifi_config = cmd_wifi + cmd_CONFIG;
        _socket?.writeln(cmd_wifi_config);
        print("send wifi + config");
      } else if (SSID_STORAGE != strings[0] || PASSWD_STORAGE != strings[1]) {
        String cmd_WIFINAME = 'WFNAME(${strings[0]})';
        String cmd_WIFIPASS = 'WFPASS(${strings[1]})';
        String cmd_wifi = cmd_WIFINAME + cmd_WIFIPASS;
        _socket?.writeln(cmd_wifi);
        print("send wifi ");
      } else if (TIME_DISPLAY_STORAGE != strings[2] ||
          TIME_FONT_STORAGE != strings[3] ||
          TABLE_LINE_STORAGE != strings[4] ||
          TABLE_FONT_STORAGE != strings[5]) {
        String cmd_CONFIG =
            'CONFIG(${strings[2] == 'false' ? '0' : '1'},${strings[3] == '5x7' ? '1' : '0'},${strings[5] == '5x7' ? '1' : '0'},${strings[4]})';
        _socket?.writeln(cmd_CONFIG);
        print("send config");
      } else {
        String cmd_CONFIG =
            'CONFIG(${strings[2] == 'false' ? '0' : '1'},${strings[3] == '5x7' ? '1' : '0'},${strings[5] == '5x7' ? '1' : '0'},${strings[4]})';
        _socket?.writeln(cmd_CONFIG);
        print("send config");
      }
      await _sharedPreferencesService.updateData('SSID', strings[0]);
      await _sharedPreferencesService.updateData('PASSWD', strings[1]);
      await _sharedPreferencesService.updateData('TIME_DISPLAY', strings[2]);
      await _sharedPreferencesService.updateData('TIME_FONT', strings[3]);
      await _sharedPreferencesService.updateData('TABLE_LINE', strings[4]);
      await _sharedPreferencesService.updateData('TABLE_FONT', strings[5]);

      List<List<String>>? data_table_read = await _readDataTableAllStorage();
      if (data_table_read != null) {
        for (int i = 0; i < data_table_read.length; i++) {
          if (i >= int.parse(TABLE_LINE ?? '0')) {
            data_table_read[i] = ['', '', ''];
          }
        }
      }
      await _sharedPreferencesService.saveParentData(data_table_read!);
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
      _showSnackBar("Reset cấu hình mặc định thiết bị...", duration: Duration(seconds: 3));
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

  void OnChange_table(List<List<String>> data_table_change) {
    data_table = data_table_change;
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
      String cmd_time = 'TIME(';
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
      cmd_time += gio +
          ':' +
          phut +
          ':' +
          giay +
          ' ' +
          thuChuoi +
          '-' +
          ngay +
          '-' +
          thang +
          '-' +
          nam +
          ',';

      ///----------------------- DATA BANG TY GIA ---------------
      String? TABLE_LINE_STORAGE =
          await _sharedPreferencesService.getValueByKey('TABLE_LINE');
      int line_MAX = int.parse(TABLE_LINE_STORAGE ?? '0');
      //print(line_MAX);
      String cmd_data = 'DATA(';
      for (int i = 0; i < line_MAX; i++) {
        for (int j = 1; j < 3; j++) {
          cmd_data += data_table![i][j];
          cmd_data += ',';
        }
        if (i == (line_MAX - 1)) {
          cmd_data =
              cmd_data.replaceRange(cmd_data.length - 1, cmd_data.length, ')');
        }
      }

      String cmd_FINAL = cmd_time + cmd_data;
      //print(cmd_data);
      print(cmd_FINAL);
      _socket?.writeln(cmd_FINAL);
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
        floatingActionButton: AnimatedFloatingActionButton(
            //Fab list
            fabButtons: <Widget>[
              ConfigPage(ConfigToPage, pageTopage),
              UpdateDevice(UpdateToDevice),
              ConnectDevice(connectToDevice, connected)
            ],
            key: key,
            durationAnimation: 200,
            colorStartAnimation: Colors.lightBlue,
            colorEndAnimation: Colors.white,
            animatedIconData: AnimatedIcons.menu_close //To principal button
            ),
      );
    } else
      return Scaffold(body: Center(child: CircularProgressIndicator()));
  }

  ///----------------- FLOATTING BUTTON -------------------
  /// when you want to close the menu you have to create
  final GlobalKey<AnimatedFloatingActionButtonState> key =
      GlobalKey<AnimatedFloatingActionButtonState>();

  /// and then assign it to the our widget library
  Widget ConfigPage(ConfigToPage, bool pageTopage) {
    return Container(
      child: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: ConfigToPage,
        heroTag: "ConfigPage",
        tooltip: 'Config',
        child: Icon(
          pageTopage ? Icons.settings : Icons.home,
          size: 40,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget ConnectDevice(
    connectToDevice,
    bool connected,
  ) {
    return Container(
      child: FloatingActionButton(
        backgroundColor: isConnecting 
          ? Colors.orange 
          : (connected ? Colors.red : Colors.green),
        onPressed: isConnecting ? null : connectToDevice,
        heroTag: "ConnectDevice",
        tooltip: isConnecting ? 'Đang kết nối...' : (connected ? 'Ngắt kết nối' : 'Kết nối'),
        child: isConnecting
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : connected
                ? Icon(
                    Icons.sensors_off,
                    size: 40,
                    color: Colors.white,
                  )
                : Icon(
                    Icons.sensors,
                    size: 40,
                    color: Colors.white,
                  ),
      ),
    );
  }

  Widget UpdateDevice(UpdateToDevice) {
    return Container(
      child: FloatingActionButton(
        backgroundColor: isUpdating ? Colors.orange : Colors.green,
        onPressed: isUpdating ? null : UpdateToDevice,
        heroTag: "UpdateDevice",
        tooltip: isUpdating ? 'Đang cập nhật...' : 'Cập nhật dữ liệu',
        child: isUpdating
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Icon(
                Icons.update,
                size: 40,
                color: Colors.white,
              ),
      ),
    );
  }
}
