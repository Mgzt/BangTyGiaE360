import 'package:bangtygia/widget/homePage/bangtygia.dart';
import 'package:bangtygia/widget/homePage/connect.dart';
import 'package:bangtygia/widget/homePage/time.dart';
import 'package:flutter/material.dart';
import '../widget/homePage/nameLogo.dart';

class homePage extends StatefulWidget {
  final int numberLine;
  final bool isConnected;
  final List<List<String>> data_table;
  final VoidCallback OnSubmit_TABLE;
  final Function(BuildContext) HANDLE_TEST;
  final Function(BuildContext) HANDLE_SCAN;
  final Function(BuildContext) HANDLE_SAVE;
  final Function(List<List<String>>) OnSubmit_change;
  const homePage({
    super.key,
    required this.numberLine,
    required this.data_table,
    required this.OnSubmit_TABLE,
    required this.OnSubmit_change,
    required this.isConnected,
    required this.HANDLE_TEST,
    required this.HANDLE_SCAN,
    required this.HANDLE_SAVE,
  });
  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  @override
  void initState() {
    super.initState();
    // print('home:${widget.data_table}');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(flex: 1, child: Container(child: const LogoName())),
          Expanded(
              flex: 2,
              child: Container(
                child: TimeWidget(
                  isConnected: widget.isConnected,
                ),
              )),
          Expanded(
              flex: 1,
              child: Container(
                child: ConnectActive(
                  HANDLE_SAVE: widget.HANDLE_SAVE,
                  HANDLE_SCAN: widget.HANDLE_SCAN,
                  HANDLE_TEST: widget.HANDLE_TEST,
                  OnSubmit_TABLE: widget.OnSubmit_TABLE,
                ),
              )),
          Expanded(
              flex: 5,
              child: SingleChildScrollView(
                child: Container(
                  child: BangTyGia(
                      OnSubmit_change: widget.OnSubmit_change,
                      data_table: widget.data_table,
                      numberLine: widget.numberLine),
                ),
              )),
        ],
      ),
    );
  }
}
