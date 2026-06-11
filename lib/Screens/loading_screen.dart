
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:geolocator/geolocator.dart';
import 'package:next_todo/Screens/location_screen.dart';
import 'package:next_todo/services/weather.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
@override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      getLocationData();
    });
  }
Future<void> getLocationData() async {
  await Geolocator.requestPermission(); // ✅ request permission first

  WeatherModel weatherModel = WeatherModel();
  var weatherData = await weatherModel.getLocationWeather(); // ✅ await the data

  if (!mounted) return; // ✅ safety check after async gap
  Navigator.push(context, MaterialPageRoute(builder: (context) {
    return LocationScreen(locationWeather: weatherData);
  }));
}

  Future<void> getLocationData2() async {
    WeatherModel weatherModel=WeatherModel();
    var weatherData= await weatherModel.getLocationWeather();
    print(weatherData);
    Navigator.push(context, MaterialPageRoute(builder: (context){
      return LocationScreen(locationWeather: weatherData);
    }));
   print(await Geolocator.requestPermission());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SpinKitDoubleBounce(
          color: Colors.black,
          size: 100,
        ),
      ),
     // body:
     // Center(
     //   child: ElevatedButton(onPressed:(){
     //     getLocationData();
     //   },
     //       child: Text('Get Location')),
     // ),
    );
  }
}
