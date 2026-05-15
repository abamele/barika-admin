import 'package:flutter/material.dart';

class WithdrawalWidget extends StatefulWidget {
  const WithdrawalWidget({Key? key}) : super(key: key);
  static const String routeName = "\WithdrawalWidget";

  @override
  State<WithdrawalWidget> createState() => _WithdrawalWidgetState();
}

class _WithdrawalWidgetState extends State<WithdrawalWidget> {
  Widget _rowHeader(String text, int flex) {
    return Expanded(
        flex: flex,
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade700),
              color: Colors.yellow.shade700),
          child: Text(text),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: ListView(
        children: [
          Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.all(10),
            child: const Text(
              'Orders',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 36,
              ),
            ),
          ),
          _createDataTable()
        ],
      ),
    );
  }

  DataTable _createDataTable() {
    return DataTable(
      columns: _createColumns(),
      rows: _createRows(),
      dividerThickness: 5,
      dataRowHeight: 80,
      showBottomBorder: true,
      headingTextStyle:
          TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      headingRowColor:
          MaterialStateProperty.resolveWith((states) => Colors.black),
    );
  }

  List<DataColumn> _createColumns() {
    return [
      DataColumn(label: Text('Image'), tooltip: 'Book identifier'),
      DataColumn(label: Text('Description')),
      DataColumn(label: Text('Quantity')),
      DataColumn(label: Text('Unit Price')),
      DataColumn(label: Text('Total')),
    ];
  }

  List<DataRow> _createRows() {
    return [
      DataRow(cells: [
        DataCell(Container(
          height: 100,
            width: 100,
            child: Image(
          image: AssetImage("assets/download.jpeg"),
        ))),
        DataCell(Text('Flutter Basics',
            style: TextStyle(fontWeight: FontWeight.bold))),
        DataCell(Text('David John')),
        DataCell(Text('David John')),
        DataCell(Text('David John')),
      ]),
      DataRow(cells: [
        DataCell(Container(
            height: 100,
            width: 100,
            child: Image(
              image: AssetImage("assets/rose.jpeg"),
            ))),
        DataCell(Text('Dart Internals')),
        DataCell(Text('Alex Wick')),
        DataCell(Text('Alex Wick')),
        DataCell(Text('Alex Wick')),
      ])
    ];
  }
}
