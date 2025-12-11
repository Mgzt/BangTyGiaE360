import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:async';
import 'package:intl/date_symbol_data_local.dart';

class TimeWidget extends StatefulWidget {
  final bool isConnected;
  const TimeWidget({
    super.key,
    required this.isConnected,
  });

  @override
  State<TimeWidget> createState() => _TimeWidgetState();
}

class _TimeWidgetState extends State<TimeWidget> {
  late Timer _timer;
  late String _currentTime;
  @override
  void initState() {
    super.initState();
    initializeDateFormatting(
        'vi_VN', null); // Khởi tạo dữ liệu ngôn ngữ tại đây
    _currentTime = DateFormat('HH:mm:ss a', 'vi_VN').format(DateTime.now());

    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateFormat('HH:mm:ss a', 'vi_VN').format(DateTime.now());
        // Thay thế "SA" và "CH" thành "AM" và "PM"
        _currentTime =
            _currentTime.replaceAll('SA', 'AM').replaceAll('CH', 'PM');
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: 10,
          ),
          Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.online_prediction,
                    size: 30,
                    color: widget.isConnected ? Colors.green : Colors.red,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    widget.isConnected ? "Đã kết nối" : "Chưa kết nối",
                    style: const TextStyle(color: Colors.black, fontSize: 20),
                  )
                ],
              )),
          Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('EEEE, dd MMMM, yyyy', 'vi_VN')
                        .format(DateTime.now()),
                    style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        fontFamily: 'ChakraPetch'),
                  )
                ],
              )),
          Expanded(
            flex: 6,
            child: Text(
              textAlign: TextAlign.center,
              _currentTime,
              style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 65,
                  fontFamily: 'ChakraPetch'),
            ),
          ),
        ],
      ),
    );
  }
}
