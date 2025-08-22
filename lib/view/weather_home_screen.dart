import 'package:flutter/material.dart';
import 'package:flutter_store/utils/app_colors.dart';
import 'package:flutter_store/view/weather_screen.dart';

class WeatherHomeScreen extends StatelessWidget {
  const WeatherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => WeatherScreen()),
            );
          },
          child: Image.network(
            "https://cdn3d.iconscout.com/3d/free/thumb/free-apple-weather-application-logo-10225633-8256760.png",
          ),
        ),
      ),
    );
  }
}
