import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BangTyGia extends StatefulWidget {
  final int numberLine;
  final List<List<String>> data_table;
  final Function(List<List<String>>) OnSubmit_change;
  const BangTyGia({
    Key? key,
    required this.numberLine,
    required this.data_table,
    required this.OnSubmit_change,
  }) : super(key: key);
  @override
  State<BangTyGia> createState() => _BangTyGiaState();
}

class _BangTyGiaState extends State<BangTyGia> {
  late List<List<String>> data_table = [];

  @override
  void initState() {
    super.initState();
    data_table = List.generate(widget.data_table.length,
        (index) => List<String>.from(widget.data_table[index]));
    // print('ty gia:${widget.data_table}');
  }

  void OnSubmit_Table(List<String> strings, index) {
    data_table[index] = strings;
    widget.OnSubmit_change(data_table);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 20,
          ),
          Container(
              alignment: Alignment.center,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.black, width: 2.0),
                  left: BorderSide(color: Colors.black, width: 2.0),
                  right: BorderSide(color: Colors.black, width: 2.0),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Bảng tỷ giá",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              )),
          Column(
            children: [
              Container(
                alignment: Alignment.center,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.black, width: 2.0),
                    left: BorderSide(color: Colors.black, width: 2.0),
                    right: BorderSide(color: Colors.black, width: 2.0),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "Vàng",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFEDAE32),
                            fontSize: 20),
                      ),
                      Container(
                        height: 50, // Chiều cao của gạch ngang
                        width: 1, //
                        color: Colors.black, // Màu sắc của gạch ngang
                      ),
                      Text(
                        "Mua vào",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                            fontSize: 20),
                      ),
                      Container(
                        height: 50, // Chiều cao của gạch ngang
                        width: 1, // Chiều rộng của gạch ngang
                        color: Colors.black, // Màu sắc của gạch ngang
                      ),
                      Text(
                        "Bán ra",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                            fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                      color: Colors.black,
                      width: 2), // Tạo viền xung quanh Container
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: widget.numberLine,
                  itemBuilder: (context, index) {
                    return InputRowWidget(index,
                        table_data_element: widget.data_table[index],
                        onInputValuesChanged: OnSubmit_Table);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      // ),
    );
  }
}

class InputRowWidget extends StatelessWidget {
  final int index;
  final List<String> table_data_element;
  final Function(List<String>, int) onInputValuesChanged;
  int NumberOfLine = 5;
  InputRowWidget(this.index,
      {required this.onInputValuesChanged, required this.table_data_element});

  @override
  Widget build(BuildContext context) {
    List<TextEditingController> controllers = [
      TextEditingController(
          text: table_data_element.isNotEmpty ? table_data_element[0] : ''),
      TextEditingController(
          text: table_data_element.length > 1 ? table_data_element[1] : ''),
      TextEditingController(
          text: table_data_element.length > 2 ? table_data_element[2] : ''),
    ];

    controllers.forEach((controller) {
      controller.addListener(() {
        List<String> values =
            controllers.map((controller) => controller.text).toList();
        onInputValuesChanged(values, index);
      });
    });

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              style: TextStyle(fontWeight: FontWeight.bold),
              controller: controllers[0],
              decoration: InputDecoration(
                hintText: table_data_element[0].isEmpty
                    ? 'Nhập tên ${index + 1}'
                    : table_data_element[0],
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              style: TextStyle(color: Colors.green),
              keyboardType: TextInputType.numberWithOptions(decimal: false),
              inputFormatters: [
                LengthLimitingTextInputFormatter(
                    NumberOfLine), // giới hạn 5 chữ số
                FilteringTextInputFormatter.digitsOnly,
              ],
              controller: controllers[1],
              decoration: InputDecoration(
                hintText: table_data_element[1].isEmpty
                    ? 'Nhập Mua ${index + 1}'
                    : table_data_element[1],
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              style: TextStyle(color: Colors.red),
              controller: controllers[2],
              keyboardType: TextInputType.numberWithOptions(decimal: false),
              inputFormatters: [
                LengthLimitingTextInputFormatter(
                    NumberOfLine), // giới hạn 5 chữ số
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                hintText: table_data_element[2].isEmpty
                    ? 'Nhập Bán ${index + 1}'
                    : table_data_element[2],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
