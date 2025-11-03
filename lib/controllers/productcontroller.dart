import 'package:flutter/material.dart';
import 'package:statemanagement/models/productsall/productsall.dart';
import 'package:statemanagement/service/apiservice.dart';

class ProductController with ChangeNotifier {
  List<Data>? productlist = [];
  bool isloading = false;
  Apiservice apiService = Apiservice();

  void toggle() {
    isloading = !isloading;
    notifyListeners();
  }

  Future<void> fetchdata(String token) async {
    toggle();
    productlist = await apiService.getproductsAll(token);
    toggle();
  }
}
