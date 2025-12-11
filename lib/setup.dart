import 'package:flutter/material.dart';

class ColorConst {
  static const Color primaryColor = Color(0xFFFFFFFF);
  static const Color secondaryColor = Color(0x0000ff00);
  static const Color textColor = Color(0x000000ff);
}

class CmdSlave {
  String command;

  CmdSlave(this.command);

  void execute() {
    print('Executing command: $command');
  }
}
