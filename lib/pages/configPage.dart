import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Configpage extends StatefulWidget {
  final String? IPV4;
  final String? PORT;
  final String? SSID;
  final String? PASSWD;
  final bool? TIME_DISPLAY;
  final bool? TIME_FONT;
  final String? TABLE_LINE;
  final bool? TABLE_FONT;
  final Function(List<String>) OnSubmit_CONFIG;
  final VoidCallback RESET_CONFIG;
  const Configpage({
    super.key,
    required this.IPV4,
    required this.PORT,
    required this.SSID,
    required this.PASSWD,
    required this.TIME_DISPLAY,
    required this.TIME_FONT,
    required this.TABLE_LINE,
    required this.TABLE_FONT,
    required this.OnSubmit_CONFIG,
    required this.RESET_CONFIG,
  });

  @override
  State<Configpage> createState() => _ConfigpageState();
}

class _ConfigpageState extends State<Configpage> {
  List<String> DATA_INPUT = List.filled(6, '');

  @override
  void initState() {
    super.initState();
    DATA_INPUT[0] = widget.SSID!;
    DATA_INPUT[1] = widget.PASSWD!;
    DATA_INPUT[2] = widget.TIME_DISPLAY! ? 'true' : 'false';
    DATA_INPUT[3] = widget.TIME_FONT! ? '3x4' : '5x7';
    DATA_INPUT[4] = widget.TABLE_LINE!;
    DATA_INPUT[5] = widget.TABLE_FONT! ? '3x4' : '5x7';
  }

  void OnSubmit_WIFI(List<String> strings) {
    if (strings[0].isNotEmpty) DATA_INPUT[0] = strings[0];
    if (strings[1].isNotEmpty) DATA_INPUT[1] = strings[1];
  }

  void OnSubmit_TIME_DISPLAY(bool value) {
    if (value) {
      DATA_INPUT[2] = 'true';
    } else {
      DATA_INPUT[2] = 'false';
    }
  }

  void OnSubmit_TIME_FONT(bool value) {
    if (value) {
      DATA_INPUT[3] = '3x4';
    } else {
      DATA_INPUT[3] = '5x7';
    }
  }

  void OnSubmit_TABLE_LINE(List<String> strings) {
    DATA_INPUT[4] = strings[0];
  }

  void OnSubmit_TABLE_FONT(bool value) {
    if (value) {
      DATA_INPUT[5] = '3x4';
    } else {
      DATA_INPUT[5] = '5x7';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      // alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 15,
              ),
              const Text(
                "CÀI ĐẶT",
                style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontFamily: "ChakraPetch"),
              ),
              const SizedBox(
                height: 15,
              ),
              buildSettingsSection(
                  widget.IPV4,
                  widget.PORT,
                  widget.SSID,
                  widget.PASSWD,
                  widget.TIME_DISPLAY,
                  widget.TIME_FONT,
                  widget.TABLE_LINE,
                  widget.TABLE_FONT,
                  OnSubmit_WIFI,
                  OnSubmit_TIME_DISPLAY,
                  OnSubmit_TIME_FONT,
                  OnSubmit_TABLE_LINE,
                  OnSubmit_TABLE_FONT),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      widget.RESET_CONFIG();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red, // Màu nền xanh lá cây
                    ),
                    child: const Text('Reset',
                        style: TextStyle(color: Colors.white)), // Màu chữ trắng
                  ),
                  ElevatedButton(
                    onPressed: () {
                      widget.OnSubmit_CONFIG(DATA_INPUT);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green, // Màu nền xanh lá cây
                    ),
                    child: const Text('Lưu cấu hình',
                        style: TextStyle(color: Colors.white)), // Màu chữ trắng
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildSettingsSection(
    IPV4,
    PORT,
    SSID,
    PASSWD,
    timeDisplay,
    timeFont,
    tableLine,
    tableFont,
    onsubmitWifi,
    onsubmitTimeDisplay,
    onsubmitTimeFont,
    onsubmitLine,
    onsubmitTableFont) {
  return SizedBox(
    width: double.infinity,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildIPV4Row(IPV4),
        buildPortRow(PORT),
        buildSubtitle("Cấu hình WIFI"),
        INPUT_CONFIG(
            typeInput: "NO_REG",
            onInputSubmitted: onsubmitWifi,
            inputNames: [SSID, PASSWD],
            hintTexts: const ['Enter SSID', 'Enter password']),
        buildSubtitle("Cấu hình thời gian"),
        DisplayOptionsWidget(
            title: "Hiển thị",
            onBooleanValueChange: onsubmitTimeDisplay,
            initialDisplayOption: timeDisplay,
            option1: "Có",
            option2: "Không"),
        DisplayOptionsWidget(
            title: "FONT",
            onBooleanValueChange: onsubmitTimeFont,
            initialDisplayOption: timeFont,
            option1: "3X4",
            option2: "5X7"),
        buildSubtitle("Cấu hình bảng tỷ giá"),
        INPUT_CONFIG(
            typeInput: "REG_LINE",
            onInputSubmitted: onsubmitLine,
            inputNames: [tableLine],
            hintTexts: const ['Nhập số dòng']),
        DisplayOptionsWidget(
            title: "FONT",
            onBooleanValueChange: onsubmitTableFont,
            initialDisplayOption: tableFont,
            option1: "3X4",
            option2: "5X7"),
      ],
    ),
  );
}

Widget buildIPV4Row(IPV4) {
  return Row(
    children: [
      const Text(
        "IPV4:",
        style: TextStyle(
            fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black),
      ),
      Text(
        IPV4,
        style: const TextStyle(fontSize: 20),
      ),
    ],
  );
}

Widget buildPortRow(PORT) {
  return Row(
    children: [
      const Text(
        "PORT:",
        style: TextStyle(
            fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black),
      ),
      Text(
        PORT,
        style: const TextStyle(fontSize: 20),
      ),
    ],
  );
}

Widget buildSubtitle(String text) {
  return Text(
    text,
    style: const TextStyle(
        fontSize: 25,
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontFamily: "ChakraPetch"),
  );
}

///------------- INPUT WIFI -------------
class INPUT_CONFIG extends StatelessWidget {
  final List<String> inputNames;
  final List<String> hintTexts;
  final String typeInput;
  final Function(List<String>) onInputSubmitted;
  List<TextEditingController> controllers = [];

  INPUT_CONFIG(
      {super.key, required this.inputNames,
      required this.typeInput,
      required this.hintTexts,
      required this.onInputSubmitted}) {
    controllers =
        List.generate(inputNames.length, (index) => TextEditingController());
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> textFields = [];

    if (typeInput == "REG_LINE") {
      for (int i = 0; i < inputNames.length; i++) {
        textFields.add(
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: controllers[i],
              // Onsubmit
              onChanged: (value) {
                onInputSubmitted(getTextFieldValues());
              },
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[1-9]|10$')),
              ],
              decoration: InputDecoration(
                labelText: inputNames[i],
                hintText: i < hintTexts.length ? hintTexts[i] : '',
              ),
            ),
          ),
        );
      }
    } else {
      for (int i = 0; i < inputNames.length; i++) {
        textFields.add(
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: controllers[i],
              // Input validation based on field type
              inputFormatters: _getInputFormatters(i),
              maxLength: _getMaxLength(i),
              // Onsubmit
              onChanged: (value) {
                if (_validateInput(value, i)) {
                  onInputSubmitted(getTextFieldValues());
                }
              },
              decoration: InputDecoration(
                labelText: inputNames[i],
                hintText: i < hintTexts.length ? hintTexts[i] : '',
                errorText: _getErrorText(controllers[i].text, i),
                counterText: '', // Hide character counter
              ),
            ),
          ),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: textFields,
    );
  }

  // Input validation helper methods
  List<TextInputFormatter> _getInputFormatters(int index) {
    if (inputNames[index].contains('SSID')) {
      // SSID: allow alphanumeric and basic symbols, max 32 chars
      return [LengthLimitingTextInputFormatter(32)];
    } else if (inputNames[index].contains('PASSWD')) {
      // Password: allow all printable characters, max 63 chars
      return [
        LengthLimitingTextInputFormatter(63),
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9!@#$%^&*()_+=\-\[\]{}|;:,.<>?]')),
      ];
    }
    return [];
  }

  int? _getMaxLength(int index) {
    if (inputNames[index].contains('SSID')) return 32;
    if (inputNames[index].contains('PASSWD')) return 63;
    return null;
  }

  bool _validateInput(String value, int index) {
    if (inputNames[index].contains('SSID')) {
      return value.isNotEmpty && value.length <= 32;
    } else if (inputNames[index].contains('PASSWD')) {
      return value.length >= 8 && value.length <= 63; // WPA2 minimum
    }
    return true;
  }

  String? _getErrorText(String value, int index) {
    if (value.isEmpty) return null;
    
    if (inputNames[index].contains('SSID')) {
      if (value.length > 32) return 'SSID quá dài (tối đa 32 ký tự)';
      if (value.trim().isEmpty) return 'SSID không được để trống';
    } else if (inputNames[index].contains('PASSWD')) {
      if (value.length < 8) return 'Mật khẩu ít nhất 8 ký tự';
      if (value.length > 63) return 'Mật khẩu quá dài (tối đa 63 ký tự)';
    }
    return null;
  }

  List<String> getTextFieldValues() {
    List<String> values = [];
    for (TextEditingController controller in controllers) {
      values.add(controller.text);
    }
    return values;
  }
}

///------------------- RADIO ------------------
class DisplayOptionsWidget extends StatefulWidget {
  final bool initialDisplayOption;
  final String title;
  final String option1;
  final String option2;
  final Function(bool) onBooleanValueChange;
  const DisplayOptionsWidget(
      {super.key, required this.initialDisplayOption,
      required this.title,
      required this.option1,
      required this.option2,
      required this.onBooleanValueChange});
  @override
  _DisplayOptionsWidgetState createState() => _DisplayOptionsWidgetState();
}

class _DisplayOptionsWidgetState extends State<DisplayOptionsWidget> {
  late bool _displayOption;

  @override
  void initState() {
    super.initState();
    _displayOption = widget.initialDisplayOption;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: const TextStyle(color: Colors.black, fontSize: 20, fontFamily: ''),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: RadioListTile(
                title: Text(
                  widget.option1,
                ),
                value: true,
                groupValue: _displayOption,
                onChanged: (value) {
                  widget.onBooleanValueChange(value!);
                  setState(() {
                    _displayOption = value;
                  });
                },
              ),
            ),
            Expanded(
              child: RadioListTile(
                title: Text(
                  widget.option2,
                ),
                value: false,
                groupValue: _displayOption,
                onChanged: (value) {
                  widget.onBooleanValueChange(value!);
                  setState(() {
                    _displayOption = value;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
