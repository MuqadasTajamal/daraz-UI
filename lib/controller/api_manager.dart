// import 'dart:convert';

// import 'package:flutter_store/controller/api_endpoint.dart';
// import "package:http/http.dart" as http;

// class ApiManager {
//   static getstoreproduct() async {
//     try {
//       Uri url = Uri.parse(ApiEndpoint.storeBaseURL + ApiEndpoint.products);
//       var response = await http.get(url);
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
// storemodelFromJson(str)
//         //  storemodel()
//         return data;
//       }
//     } catch (e) {
//       print(e);
//     }
//   }
// }

import 'dart:convert';

import 'package:flutter_store/controller/api_endpoint.dart';
import 'package:flutter_store/controller/credential.dart';
import 'package:http/http.dart' as http;

class ApiManager {
  static getstoreproducts() async {
    try {
      Uri url = Uri.parse(ApiEndpoint.storeBaseURL + ApiEndpoint.products);
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        return data;
      }
    } catch (e) {
      print(e);
    }
  }

  // static getcityweather(city) async {
  //   Uri url = Uri.parse(
  //     ApiEndpoint.weatherBaseURL +
  //         ApiEndpoint.city +
  //         city +
  //         "&appid=" +
  //         Credential.API_KEY,
  //   );

  //   try {
  //     var responsed = await http.get(url);
  //     if (responsed.statusCode == 200) {
  //       var data = jsonDecode(responsed.body);
  //       print(data);
  //       print(data);
  //     }
  //   } catch (e) {
  //     print(e);
  //   }
  // }
}
















// storemodelFromJson(str)  list
// storemodel.fromJson()map