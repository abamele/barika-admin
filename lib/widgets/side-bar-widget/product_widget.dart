import 'package:barika_admin_panel/constants/colors.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/allProduct-provider.dart';
import '../../services/utils.dart';

class ProductWidget extends StatefulWidget {
  const ProductWidget({Key? key}) : super(key: key);
  static const String routeName = "\ProductWidget";

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  @override
  Widget build(BuildContext context) {
    AllProductProvider allProductProvider =
        Provider.of<AllProductProvider>(context);
    allProductProvider.getAllProductData();
    Size size = Utils(context).getScreenSize;

    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: ListView(
        children: [
          Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.all(10),
            child: const Text(
              'All Products',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 36,
              ),
            ),
          ),
          DataTable(
            columns: _createColumns(),
            rows: List.generate(allProductProvider.getAllProductDataList.length,
                (index) {
              var data = allProductProvider.getAllProductDataList[index];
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
                  DataCell(ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: kPrimaryColor),
                    child: Text("Update"),
                    onPressed: () {},
                  )),
                  DataCell(ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: crimsonColor),
                    child: Text("Delete"),
                    onPressed: () {},
                  )),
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
      DataColumn(label: Text('Minimum Order')),
      DataColumn(label: Text('Unit Price')),
      DataColumn(label: Text('Tools')),
      DataColumn(label: Text('Tools')),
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
