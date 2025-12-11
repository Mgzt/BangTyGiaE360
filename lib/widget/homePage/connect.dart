import 'package:flutter/material.dart';

class ConnectActive extends StatefulWidget {
  final VoidCallback OnSubmit_TABLE;
  final Function(BuildContext) HANDLE_TEST;
  final Function(BuildContext) HANDLE_SCAN;
  final Function(BuildContext) HANDLE_SAVE;
  const ConnectActive({
    super.key,
    required this.OnSubmit_TABLE,
    required this.HANDLE_TEST,
    required this.HANDLE_SCAN,
    required this.HANDLE_SAVE,
  });

  @override
  State<ConnectActive> createState() => _ConnectActiveState();
}

class _ConnectActiveState extends State<ConnectActive> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Expanded(
                child: Text(
              "Chức năng",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            )),
            Expanded(
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly, // Để căn giữa các nút
                children: [
                  ElevatedButton(
                    onPressed: () {
                      widget.HANDLE_TEST(context);
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                          Colors.blue), // Màu nền của nút
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.safety_check,
                          color: Colors.white,
                        ), // Icon
                        SizedBox(width: 5), // Khoảng cách giữa icon và chữ
                        Text(
                          'Kiểm tra',
                          style: TextStyle(color: Colors.white),
                        ), // Chữ
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      widget.HANDLE_SCAN(context);
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                          Colors.orange), // Màu nền của nút
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.wifi_tethering,
                          color: Colors.white,
                        ), // Icon
                        SizedBox(width: 5), // Khoảng cách giữa icon và chữ
                        Text('Quét',
                            style: TextStyle(color: Colors.white)), // Chữ
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      widget.HANDLE_SAVE(context);
                      widget.OnSubmit_TABLE();
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                          Colors.green), // Màu nền của nút
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.save,
                          color: Colors.white,
                        ), // Icon
                        SizedBox(width: 5), // Khoảng cách giữa icon và chữ
                        Text('Lưu',
                            style: TextStyle(color: Colors.white)), // Chữ
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
