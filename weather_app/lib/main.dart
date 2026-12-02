import 'package:flutter/material.dart';
import 'package:weather_app/utilities/constants.dart';
import 'package:weather_app/widgets/glass_card.dart';
import 'package:weather_app/widgets/gradient_background.dart';
import 'package:weather_app/widgets/info_tile.dart';
import 'package:weather_app/widgets/sun_times_card.dart';
import 'package:weather_app/widgets/wind_compass.dart';
import 'package:weather_app/widgets/current_weather_header.dart';
import 'package:weather_app/models/weather_data.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(        
       ///backgroundColor: const Color.fromARGB(255, 235, 209, 171),
        appBar: AppBar(
          title: Text('Weather App'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome to the Weather App!',
                style: kCityTextStyle,
              ),
              SizedBox(height: 20),
              GlassCard(
                child: Text(
                  'This is a glass card.',
                  style: kCardLabelStyle,
                ),
              ),
              SizedBox(height: 20),
              GradientBackground(
                colors: [
                  Colors.red,
                  Colors.yellow,
                  Colors.green,
                  Colors.blue,
                  Colors.indigo,
                  Colors.purple,
                ],
                child: Text(
                  "Gradient Background",
                  style: kCityTextStyle,
                ),
              ),
              //SizedBox(height: 20),
              /*InfoTile(
                icon: Icons.sunny,
                label: 'sunny',
                value: '21',
                caption: 'weather info tile',
                trailing: Icon(Icons.arrow_upward, color: Colors.blue),
              
              ),*/              

              SizedBox(height: 20),
              SunTimesCard(
                sunrise: DateTime.now(),
                sunset: DateTime.now()),

                SizedBox(height: 20),
              WindCompass(degrees: 97),

              CurrentWeatherHeader(weather: WeatherData(
                city: 'Busan',
                country: 'KR',
                conditionId: 801,
                description: 'few clouds',
                iconCode: '02d',
                temperature: 18.4,
                feelsLike: 17.9,
                tempMin: 17.0,
                tempMax: 19.2,
                humidity: 77,
                pressure: 1016,
                visibility: 10000,
                windSpeed: 3.6,
                windDeg: 320,
                sunrise: DateTime.utc(2026, 11, 22, 22, 13), // = 7:13 AM in Korea
                sunset: DateTime.utc(2026, 11, 23, 8, 26), // = 5:26 PM in Korea
                updatedAt: DateTime.now().toUtc(),
                timezoneOffset: 32400, 
              )),
            ],     
          ),
        ),
        
      ),
    );
  }
}
