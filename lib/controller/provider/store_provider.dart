// import 'package:flutter/material.dart';
// import 'package:flutter_store/controller/api_manager.dart';

// class StoreProvider extends ChangeNotifier {
//   var product;
//   getproduct() async {
//     try {
//       var data = await ApiManager.getstoreproduct();
//       if (data != null) {
//         product == data;
//         print(data);
//         notifyListeners();
//       }
//     } catch (e) {
//       print(e);
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_store/controller/api_manager.dart';

class StoreProvider extends ChangeNotifier {
  var products;

  getproducts(context) async {
    try {
      var data = await ApiManager.getstoreproducts();
      if (data != null) {
        products = data;
        notifyListeners();

        print(data);
      }
    } catch (e) {
      print(e);
    }
  }
}
