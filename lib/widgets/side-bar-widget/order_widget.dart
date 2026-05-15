import 'package:barika_admin_panel/providers/order-provider.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/utils.dart';

class OrderWidget extends StatefulWidget {
  const OrderWidget({Key? key}) : super(key: key);
  static const String routeName = "\OrderWidget";

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  bool appoved = false;

  Widget _rowHeader(String text, int flex) {
    return Expanded(
        flex: flex,
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade700),
              color: Colors.yellow.shade700),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              text,
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ));
  }

  Widget orderData(int flex, Widget widget) {
    return Expanded(
      flex: flex,
      child: Container(
        height: 66,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade700),
            color: Colors.yellow.shade700),
        child: Padding(padding: const EdgeInsets.all(8.0), child: widget),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    OrderProvider orderProvider = Provider.of<OrderProvider>(context);
    orderProvider.getOrderData();
    Size size = Utils(context).getScreenSize;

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
          Row(
            children: [
              DropdownButton(
                  hint: Text("Filter by"),
                  items: [
                    DropdownMenuItem(
                      value: "Date",
                      child: Text("Date"),
                    ),
                    DropdownMenuItem(
                      value: "Comments",
                      child: Text("Comments"),
                    ),
                    DropdownMenuItem(
                      value: "Views",
                      child: Text("Views"),
                    ),
                  ],
                  onChanged: (value) {}),
              SizedBox(
                width: 20.0,
              ),
              DropdownButton(
                  hint: Text("Order by"),
                  items: [
                    DropdownMenuItem(
                      value: "Date",
                      child: Text("Date"),
                    ),
                    DropdownMenuItem(
                      value: "Comments",
                      child: Text("Comments"),
                    ),
                    DropdownMenuItem(
                      value: "Views",
                      child: Text("Views"),
                    ),
                  ],
                  onChanged: (value) {}),
            ],
          ),
          SizedBox(height: 20,),
          DataTable(
            columns: _createColumns(),
            rows: List.generate(orderProvider.getOrderProductDataList.length,
                (index) {
              var data = orderProvider.getOrderProductDataList[index];
              return DataRow(
                cells: [
                  DataCell(Text("${data.dateAdded}\n${data.timeAdded}")),
                  DataCell(Container(
                      height: 60,
                      width: 60,
                      child: FancyShimmerImage(
                        imageUrl: "${data.productImage}",
                        height: size.height * 0.2,
                        boxFit: BoxFit.fill,
                      ))),
                  DataCell(Text("${data.productDescription}")),
                  DataCell(Text("${data.orderQuantity}")),
                  DataCell(Text("${data.productOriginalPrice}")),
                  DataCell(Text("${data.totalUnit}")),
                  DataCell(Text("${data.deliverTo}")),
                ],
              );
            }),
            dividerThickness: 5,
            dataRowHeight: 80,
            showBottomBorder: true,
            headingTextStyle:
                TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            headingRowColor:
                MaterialStateProperty.resolveWith((states) => Colors.black),
          )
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
      DataColumn(label: Text('Date/Time')),
      DataColumn(label: Text('Image'), tooltip: 'Book identifier'),
      DataColumn(label: Text('Description')),
      DataColumn(label: Text('Quantity')),
      DataColumn(label: Text('Unit Price')),
      DataColumn(label: Text('Total')),
      DataColumn(label: Text('Buyers')),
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
