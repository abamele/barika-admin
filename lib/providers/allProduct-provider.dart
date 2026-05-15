import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

import '../models/product-model.dart';

class AllProductProvider with ChangeNotifier {
  ProductModel? productModel;

  List<ProductModel> allProductDataList = [];
  void getAllProductData() async {
    List<ProductModel> newList = [];

    QuerySnapshot reviewAllProductValue = await FirebaseFirestore.instance
        .collection("products")
        .orderBy("dateAdded", descending: true)
        .get();
    print(reviewAllProductValue);
    reviewAllProductValue.docs.forEach((element) {
      ProductModel productModel = ProductModel(
        //product data
        //productId: element.get("productId"),
        productImage: element.get("productImage"),
        productDescription: element.get("productDescription"),
        productOriginalPrice: element.get("productOriginalPrice"),
        productDiscountPrice: element.get("productDiscountPrice"),
        orderQuantity: element.get("OrderQuantity"),
        dateAdded: element.get("dateAdded"),
        timeAdded: element.get("timeAdded"), totalUnit: 0, isChecked: false,
      );
      newList.add(productModel);
    });
    allProductDataList = newList;
    notifyListeners();
  }

  List<ProductModel> get getAllProductDataList {
    return allProductDataList;
  }
}
