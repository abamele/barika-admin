import 'package:barika_admin_panel/models/category-model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class CategoryProvider with ChangeNotifier {
  CategoryModel? categoryModel;

  List<CategoryModel> categoryDataList = [];
  void getCategoryData() async {
    List<CategoryModel> newList = [];

    QuerySnapshot reviewCategoryValue = await FirebaseFirestore.instance
        .collection("categories")
        .orderBy("dateAdded", descending: true)
        .get();
    print(reviewCategoryValue);
    reviewCategoryValue.docs.forEach((element) {
      CategoryModel productModel = CategoryModel(
        categoryImage: element.get("categoryImage"),
        categoryName: element.get("productCategory"),
        dateAdded: element.get("dateAdded"),
        timeAdded: element.get("timeAdded"),
      );
      newList.add(productModel);
    });
    categoryDataList = newList;
    notifyListeners();
  }

  List<CategoryModel> get getCategoryDataList {
    return categoryDataList;
  }

  List<CategoryModel> filterDataByCategory(String selectedCategory) {
    return categoryDataList.where((item) => item.categoryName == selectedCategory).toList();
  }
}
