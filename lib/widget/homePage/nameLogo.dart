import 'package:flutter/material.dart';

class LogoName extends StatefulWidget {
  const LogoName({super.key});

  @override
  State<LogoName> createState() => _LogoNameState();
}

class _LogoNameState extends State<LogoName> {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Column(
        children: [
          Expanded(
            flex: 5,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image(
                    image: AssetImage('assets/360logoapp.png'),
                  ),
                  Image(image: AssetImage('assets/glodLogo.png'))
                ]),
          ),
          Text(
            "BẢNG TỶ GIÁ VÀNG",
            style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 25),
          )
        ],
      ),
    );
  }
}
