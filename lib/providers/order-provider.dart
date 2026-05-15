import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

import '../models/product-model.dart';

class OrderProvider with ChangeNotifier {
  ProductModel? productModel;

  List<ProductModel> orderDataList = [];
  void getOrderData() async {
    List<ProductModel> newList = [];

    QuerySnapshot reviewOrderValue = await FirebaseFirestore.instance
        .collection("Sellers")
        .orderBy("dateAdded", descending: true) 
        .get();
    print(reviewOrderValue);
    reviewOrderValue.docs.forEach((element) {
      ProductModel productModel = ProductModel(
        //product data
        //productId: element.get("productId"),
        productImage: element.get("productImage"),
        productDescription: element.get("productDescription"),
        productOriginalPrice: element.get("productOriginalPrice"),
        productDiscountPrice: element.get("productDiscountPrice"),
        orderQuantity: element.get("OrderQuantity"),
        addresse: element.get("addresse"),
        deliverTo: element.get("deliverTo"),
        sellerName: element.get("sellerName"),
        sellerEmail: element.get("sellerEmail"),
        sellerPhoneNumber: element.get("sellerPhoneNumber"),
        dateAdded: element.get("dateAdded"),
        timeAdded: element.get("timeAdded"),
        totalUnit: element.get("totalUnit"),
        total: element.get("total"),
        status: element.get("status"), isChecked: false,
      );
      newList.add(productModel);
    });
    orderDataList = newList;
    notifyListeners();
  }

  List<ProductModel> get getOrderProductDataList {
    return orderDataList;
  }
}
