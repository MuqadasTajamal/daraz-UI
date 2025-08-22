import "package:flutter/material.dart";
import "package:flutter_store/components/custom_textfield.dart";
import "package:flutter_store/controller/provider/weather_provider.dart";
import "package:provider/provider.dart";

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<WeatherProvider>().getCityWeather();
  }

  @override
  Widget build(BuildContext context) {
    var s = MediaQuery.of(context).size;
    return Scaffold(
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     var p = context.read<WeatherProvider>();
      //     p.getCityWeather();
      //   },
      // ),
      body: Container(
        height: s.height,
        width: s.width,
        decoration: BoxDecoration(
          // color: Colors.red,
          image: DecorationImage(
            image: NetworkImage(
              "https://plus.unsplash.com/premium_photo-1667076649924-d784d205cbba?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8c3VubnklMjB3ZWF0aGVyfGVufDB8fDB8fHww",
            ),
            fit: BoxFit.cover,
            // colorFilter: ColorFilter.mode(color, const Color.fromARGB(255, 66, 63, 63))
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Builder(
            builder: (context) {
              var p = context.watch<WeatherProvider>();

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 40,
                    width: 300,
                    child: CustomTextfield(
                      // controller: p.controller,
                      onTap: () {
                        p.getCityWeather();
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  p.weatherdata == null
                      ? CircularProgressIndicator()
                      : Column(
                        children: [
                          Text(
                            p.weatherdata["name"],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            p.weatherdata["temp"],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),

                          Text(
                            p.weatherdata["weather"]["main"],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "h:",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "25°",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(width: 30),
                              Text(
                                "L:",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "25°",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
