import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:next_todo/services/weather.dart';
import 'package:next_todo/widgets/custom_conatainer/custom_conatainer.dart';
import 'package:next_todo/Screens/city_screen.dart';

class LocationScreen extends StatefulWidget {
  LocationScreen({this.locationWeather});
  final locationWeather;
  //const LocationScreen({super.key});
  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  WeatherModel weather = WeatherModel();
  late int temp;
  late String weatherIcon;
  late String cityName;
  late String weatherMessage;
  late int time;
  late int timee2;
  late int humidity;
  late double humidityy;

  String formatTime(int timestamp) {
    DateTime time =
    DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    String period = time.hour >= 12 ? 'PM' : 'AM';

    return "${time.hour.toString().padLeft(2, '0')}:"
        "${time.minute.toString().padLeft(2, '0')} $period";
  }
  @override
  void initState() {
    updateUI(widget.locationWeather);
    super.initState();
  }

  void updateUI(dynamic weatherData) {
    setState(() {
      if (weatherData == null) {
        temp = 0;
        weatherIcon = 'error';
        weatherMessage = 'unable to get data';
        cityName = '';
        time=0;
        timee2=0;
        humidity=0;
        humidityy=0;
        return;
      }
      double temperature = weatherData['main']['temp'];
      temp = temperature.toInt();
      var condition = weatherData['weather'][0]['id'];
      weatherIcon = weather.getWeatherIcon(temp);
      weatherMessage = weather.getMessage(temp);
      cityName = weatherData['name'];
      time =weatherData['sys']['sunrise'];
      timee2 =weatherData['sys']['sunset'];
      humidity=weatherData['main']['humidity'];
      humidityy=weatherData['wind']['speed'].toDouble();
      print(humidity);
      print(humidityy);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () async {
              var weatherData = await weather.getLocationWeather();
              updateUI(weatherData);
            },
            child: Icon(
              Icons.near_me,
              size: 40,
              color: Colors.lightBlue.shade50,
            ),
          ),
          TextButton(
            onPressed: () async {
              var typeName = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return CityScreen();
                  },
                ),
              );
              if (typeName != null) {
                var weatherData = await weather.getCityWeather(typeName);
                updateUI(weatherData);
              }
            },
            child: Icon(
              Icons.location_city,
              size: 40,
              color: Colors.lightBlue.shade50,
            ),
          ),
        ],
        backgroundColor: Color(0xff77B5FE),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://www.solidbackgrounds.com/images/4096x2304/4096x2304-french-sky-blue-solid-color-background.jpg',
            ),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.9),
              BlendMode.dstATop,
            ),
          ),
        ),
        constraints: BoxConstraints.expand(),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: 50),
                Container(
                  //verticalMargin:0,
                  // width: 0.6,
                  // height: 0.2,
                  // glassEffect: true,
                  child: Column(
                    //crossAxisAlignment: .center,
                    children: [
                      Row(
                        mainAxisAlignment: .center,
                        children: [
                          Text(
                            '$temp°',
                            style: TextStyle(
                              fontSize: 50,
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(weatherIcon, style: TextStyle(fontSize: 50)),
                        ],
                      ),
                      Text(
                        cityName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                CustomContainer(
                  width: 0.9,
                  height: 0.10,
                  glassEffect: true,
                  child: Text(
                    //'lkjhgfdswertyuiop09876543wsazxcvbnmloiuytre',
                    '$weatherMessage in $cityName',
                    maxLines: 2,
                    textAlign: TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                CustomContainer(
                  horizontalPad: 10,
                  verticalPad: 15,
                  width: 0.9,
                  height: 0.3,
                  glassEffect: true,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                      spacing: 8,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Yesterday',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Today',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Thursday',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Friday',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Saturday',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Sunday',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Monday',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Tuesday',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                'Wednesday',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Icon(
                                Icons.water_drop,
                                color: Colors.blue.shade300,
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Icon(
                                Icons.thunderstorm,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              child: Icon(Icons.wb_sunny, color: Colors.amber),
                            ),
                            Spacer(),
                            Text('31° / 24°'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                // CustomContainer(
                //   glassEffect: true,
                //   width: 0.9,
                //   horizontalPad:10,
                //   child: Row(
                //     mainAxisAlignment: .spaceAround,
                //     children: [
                //       Column(
                //         children: [
                //           Text(
                //             "Sunrise",
                //             style: TextStyle(color: Colors.white, fontSize: 23),
                //           ),
                //           Text(
                //             formatTime(time),
                //             style: TextStyle(color: Colors.white,fontSize: 20, fontWeight: FontWeight.bold,)),
                //           Icon(Icons.wb_sunny, size: 50, color: Colors.orange),
                //         ],
                //       ),
                //       //SizedBox(width: 120),
                //       Column(
                //         children: [
                //           Text(
                //             "Sunset",
                //             style: TextStyle(color: Colors.white, fontSize: 23),
                //           ),
                //           Text(
                //             formatTime(timee2),
                //               style:TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold,)),
                //           Icon(
                //             Icons.nightlight_round, size: 50, color: Colors.deepOrange,),
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
                CustomContainer(
                  glassEffect: true,
                  width:0.9,
                  horizontalPad: 10,
                  height: 0.20,
                  child: DefaultTabController(
                    length: 2,
                    child: Column(
                      children: [
                        TabBar(
                          labelColor: Colors.white,labelStyle:TextStyle(fontWeight: FontWeight.w500,fontSize: 20),
                          unselectedLabelColor: Colors.white70,unselectedLabelStyle:TextStyle(fontWeight: FontWeight.w500,fontSize: 20),
                          indicatorColor: Colors.white,
                          tabs: [
                            Tab(text: "Sunrise"),
                            Tab(text: "Sunset"),
                          ],
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    formatTime(time),
                                    style:TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  // SizedBox(height:3),
                                   Icon(
                                    Icons.wb_sunny,
                                    size: 50,
                                    color: Colors.orange,
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    formatTime(timee2),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                   //SizedBox(height: 3),
                                   Icon(
                                    Icons.nightlight_round,
                                    size: 50,
                                    color: Colors.deepOrange,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding:EdgeInsets.only(bottom: 20),
                  child: CustomContainer(
                      glassEffect: true,
                      width:0.9,
                      height: 0.20,
                      horizontalPad: 10,
                      verticalPad: 30,
                      child:Row(
                        mainAxisAlignment: .spaceAround,
                        children: [
                          Column(
                            children: [
                              Icon(
                                Icons.wb_sunny,
                                size:45,
                                color: Colors.orange,
                              ),
                              Text('UV index',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text('Moderate',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize:15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          VerticalDivider(thickness:1.5,color: Colors.white,indent: 10,endIndent: 10,radius:BorderRadiusGeometry.circular(40),),
                          Column(
                            children: [
                              Icon(
                                Icons.water_drop,
                                size: 45,
                                color: Colors.white,
                              ),
                              Text('Humidity',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text('$humidity %',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize:15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          VerticalDivider(color: Colors.white,indent: 10,endIndent: 10,thickness: 1.5,radius: BorderRadiusGeometry.circular(10)),
                          Column(
                            children: [
                              Icon(
                                Icons.air,
                                size: 45,
                                color: Colors.white70,
                              ),
                              Text('Wind',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text('$humidityy km/h',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      )

                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
