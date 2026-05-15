import 'package:barika_admin_panel/constants/colors.dart';
import 'package:barika_admin_panel/providers/category-provider.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/category-model.dart';
import '../../services/utils.dart';

class AllCategoryWidget extends StatefulWidget {
  const AllCategoryWidget({Key? key}) : super(key: key);
  static const String routeName = "\AllCategory";

  @override
  State<AllCategoryWidget> createState() => _AllCategoryWidgetState();
}

class _AllCategoryWidgetState extends State<AllCategoryWidget> {
  String? selectedCategoryName;
  List<CategoryModel> filteredDataList = [];

  @override
  Widget build(BuildContext context) {
    CategoryProvider categoryProvider =
    Provider.of<CategoryProvider>(context);
    categoryProvider.getCategoryData();
    Size size = Utils(context).getScreenSize;
    if (selectedCategoryName != null) {
      filteredDataList = categoryProvider
          .filterDataByCategory(selectedCategoryName!);
    } else {
      filteredDataList = categoryProvider.getCategoryDataList;
    }
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: ListView(
        children: [
          Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.all(10),
            child: const Text(
              'All Category',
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
                  value: selectedCategoryName,
                  items: categoryProvider.getCategoryDataList
                      .map((item) => DropdownMenuItem<String>(
                    value: item.categoryName,
                    child: Text(item.categoryName.toString()),
                  ))
                      .toSet()
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategoryName = value;
                    });
                  }),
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
            rows: List.generate(filteredDataList.length,
                    (index) {
                  var data = filteredDataList[index];
                  return DataRow(
                    cells: [
                      DataCell(Text("${index}")),
                      DataCell(Container(
                          height: 60,
                          width: 60,
                          child: FancyShimmerImage(
                            imageUrl: "${data.categoryImage}",
                            height: size.height * 0.2,
                            boxFit: BoxFit.fill,
                          ))),
                      DataCell(Text("${data.categoryName}")),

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

  List<DataColumn> _createColumns() {
    return [
      DataColumn(label: Text('Id')),
      DataColumn(label: Text('Image'), tooltip: 'Book identifier'),
      DataColumn(label: Text('Category Name')),
      DataColumn(label: Text('Tools')),
      DataColumn(label: Text('Tools')),
    ];
  }

}
