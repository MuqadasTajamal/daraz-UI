import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherProvider extends ChangeNotifier {
  var weatherdata;
  TextEditingController controller = TextEditingController();

  getCityWeather() async {
    try {
      var city = controller.text;

      var Url = Uri.parse(
        "https://api.openweathermap.org/data/2.5/weather?q=london&appid=4ddfc8da0bda2a7cd68a6282d927e971",
      );

      var response = await http.get(Url);
      var data = jsonDecode(response.body);
      print(response.body);
    } catch (e) {
      print(e);
    }

    // var city= controller.text;
    // ApiManager.getcityweather(city);
  }
}
