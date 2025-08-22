import "package:flutter/material.dart";
import "package:flutter_store/controller/provider/store_provider.dart";
import "package:flutter_store/controller/provider/weather_provider.dart"
    show WeatherProvider;
import "package:flutter_store/view/daraz_screen.dart";
import "package:flutter_store/view/insta_screen.dart";
import "package:flutter_store/view/store_screen.dart";
import "package:flutter_store/view/weather_home_screen.dart";
import "package:flutter_store/view/weather_screen.dart";
import "package:provider/provider.dart";

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StoreProvider()),
        ChangeNotifierProvider(create: (_) => WeatherProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // home: InstaScreen(),
        home: DarazScreen(),
        // home: WeatherScreen(),
        // home: WeatherHomeScreen(),
        // StoreScreen(),
      ),
    );
  }
}
