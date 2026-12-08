import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weather/hourly_forecast.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/widgets/hourly_forecast.dart';
import 'package:weather/widgets/weak_forecast.dart';
import 'package:weather/widgets/weather_card%20.dart';

class HomeScreen extends StatelessWidget {
 HomeScreen({super.key});

   final WeatherModel weather =  WeatherModel(
    city: 'Karachi',
    country: 'Pakistan',
    temperature: 28,
    condition: 'Partly Cloudy',
    feelsLike: 31,
    humidity: 65,
    wind: 15,
    sunrise: '6:12 AM',
    sunset: '6:45 PM',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/home_bg.png', fit: BoxFit.cover),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),

                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.location_on, color: Colors.white, size: 25),
                        SizedBox(width: 5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              weather.city,
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              weather.country,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(
                          Icons.notifications_none_outlined,
                          size: 25,
                          color: Colors.white,
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.settings, size: 25, color: Colors.white),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      children: [
                        Image.asset('assets/sun.png', height: 85, width: 85),

                        const SizedBox(width: 10),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Weatherly',
                              style: TextStyle(
                                fontSize: 30,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              'Live Weather, Better Day',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${weather.temperature}°C',
                            style: TextStyle(
                              fontSize: 70,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: [
                              Image.asset(
                                'assets/sun.png',
                                height: 40,
                                width: 40,
                              ),
                              Text(
                                weather.condition,
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(
                                Icons.thermostat_outlined,
                                color: Colors.white60,
                              ),
                              Text(
                              'Feels like ${weather.feelsLike}°C',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.55),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                detailcard(
                                  icon: Icons.water_drop,
                                  iconColor: Colors.lightBlue,
                                  text: '${weather.humidity}%',
                                  text1: 'Humidity',
                                ),
                                detailcard(
                                  icon: Icons.air,
                                  text: '${weather.wind} km/h',
                                  text1: 'Wind',
                                ),
                                detailcard(
                                  icon: Icons.sunny,
                                  iconColor: Colors.orangeAccent,
                                  text: weather.sunrise,
                                  text1: 'Sunrise',
                                ),
                                detailcard(
                                  icon: Icons.cloud,
                                  iconColor: Colors.lightBlue.shade300,
                                  text: weather.sunset,
                                  text1: 'Sunset',
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                'Hourly Forecast',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          HourlyForecastScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'View all',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              // SizedBox(width: 5,),
                              Icon(Icons.arrow_forward, color: Colors.black),
                            ],
                          ),
                          SizedBox(height: 5),
                          Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.55),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                hourlyForecast(
                                  text: 'Now',
                                  image: 'assets/weather/sun_cloud.png',
                                  text1: '28°',
                                ),
                                hourlyForecast(
                                  text: '10 AM',
                                  image: 'assets/weather/cloud.png',
                                  text1: '27°',
                                ),
                                hourlyForecast(
                                  text: '11 AM',
                                  image: 'assets/weather/cloudy.png',
                                  text1: '25°',
                                ),
                                hourlyForecast(
                                  text: '12 PM',
                                  image: 'assets/weather/light_rain.png',
                                  text1: '23°',
                                ),
                                hourlyForecast(
                                  text: '1 PM',
                                  image: 'assets/weather/heavy_rain.png',
                                  text1: '22°',
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                '7-Day Forecast',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  'View all',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              // SizedBox(width: 5,),
                              Icon(Icons.arrow_forward, color: Colors.black),
                            ],
                          ),
                          SizedBox(height: 5),
                          Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.55),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                weaklyForecast(
                                  text: 'Today',
                                  image: 'assets/weather/sun_cloud.png',
                                  text1: '28°/22°',
                                ),
                                weaklyForecast(
                                  text: 'Mon',
                                  image: 'assets/weather/sunny.png',
                                  text1: '30°/24°',
                                ),
                                weaklyForecast(
                                  text: 'Tue',
                                  image: 'assets/weather/cloudy.png',
                                  text1: '26°/22°',
                                ),
                                weaklyForecast(
                                  text: 'Wed',
                                  image: 'assets/weather/thunder.png',
                                  text1: '28°/18°',
                                ),
                                weaklyForecast(
                                  text: 'Thu',
                                  image: 'assets/weather/light_rain.png',
                                  text1: '24°/16°',
                                ),
                                weaklyForecast(
                                  text: 'Fri',
                                  image: 'assets/weather/heavy_rain.png',
                                  text1: '22°/16°',
                                ),
                                weaklyForecast(
                                  text: 'Sun',
                                  image: 'assets/weather/thunder.png',
                                  text1: '24°/18°',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}



