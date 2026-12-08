import 'package:flutter/material.dart';
import 'package:weather/widgets/container.dart';
import 'package:weather/widgets/hourly_forecast.dart';
import 'package:weather/widgets/temperature_graph.dart';

class HourlyForecastScreen extends StatelessWidget {
  const HourlyForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("Hourly Forecast"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        //   elevation: 0,
        //  surfaceTintColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/hourly_forecast_bg.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    //  width: MediaQuery.of(context).size.width * 0.85,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.white),
                        SizedBox(width: 5),
                        Text('Karachi, Pakistan'),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                  child: Container(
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
                ),
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: TemperatureGraph(),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    
                    ContainerSize(icon: Icons.air, txt1: 'Wind', txt2: '15km/h'),
                    ContainerSize(icon: Icons.water_drop, txt1: 'Humidity', txt2: '65%'),
                    ContainerSize(icon: Icons.storm, txt1: 'Pressure', txt2: '1012 hPa')
                    // Container(
                    //   padding: EdgeInsets.all(16),
                    //   decoration: BoxDecoration(
                    //     color: Colors.white.withOpacity(0.55),
                    //     borderRadius: BorderRadius.circular(20),
                    //   ),
                      
                    //     child: Column(
                          
                    //       children: [
                            
                    //         Icon(Icons.air,color: Colors.black,),
                    //         Text('Wind', style: TextStyle(color: Colors.black),),
                    //         Text('15km/h', style: TextStyle(color: Colors.black),)
                    //       ],
                    //     ),
                      
                    // ),
                    //  Container(
                    //   padding: EdgeInsets.all(16),
                    //   decoration: BoxDecoration(
                    //     color: Colors.white.withOpacity(0.55),
                    //     borderRadius: BorderRadius.circular(20),
                    //   ),
                    //   child: Center(
                    //     child: Column(
                    //       children: [
                    //         Icon(Icons.air,color: Colors.black,),
                    //         Text('Wind', style: TextStyle(color: Colors.black),),
                    //         Text('15km/h', style: TextStyle(color: Colors.black),)
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    //  Container(
                    //   padding: EdgeInsets.all(16),
                    //   decoration: BoxDecoration(
                    //     color: Colors.white.withOpacity(0.55),
                    //     borderRadius: BorderRadius.circular(20),
                    //   ),
                    //   child: Center(
                    //     child: Column(
                    //       children: [
                    //         Icon(Icons.air,color: Colors.black,),
                    //         Text('Wind', style: TextStyle(color: Colors.black),),
                    //         Text('15km/h', style: TextStyle(color: Colors.black),)
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
