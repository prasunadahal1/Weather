import 'package:next_todo/services/networking.dart';
import 'package:next_todo/Screens/location_screen.dart';
import 'package:geolocator/geolocator.dart';
  const apiKey="0466c85896d55a78accb0eeffc7fb070";

class WeatherModel {
  Future<dynamic> getCityWeather(String cityName)async{
   // var url = '$openWeatherMapURL?q=$cityName&appid=$apiKey&units=metric';
    Networking networkHelper=Networking('https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=0466c85896d55a78accb0eeffc7fb070&units=metric');
    var weatherData= await networkHelper.getData();
    return weatherData;
  }
  Future<dynamic> getTime(int time) async{
    Networking networkHelper=Networking('https://api.openweathermap.org/data/2.5/weather?q=$time&appid=0466c85896d55a78accb0eeffc7fb070&units=metric');
    var weatherData= await networkHelper.getData();
    return weatherData;
  }
  Future<dynamic> getHumidity(int humidity) async{
    Networking networkHelper=Networking('https://api.openweathermap.org/data/2.5/weather?q=$humidity&appid=0466c85896d55a78accb0eeffc7fb070&units=metric');
    var weatherData= await networkHelper.getData();
    return weatherData;
  }
  Future<dynamic> getHumidityy(int humidityy) async{
    Networking networkHelper=Networking('https://api.openweathermap.org/data/2.5/weather?q=$humidityy&appid=0466c85896d55a78accb0eeffc7fb070&units=metric');
    var weatherData= await networkHelper.getData();
    return weatherData;
  }
  Future<dynamic> getLocationWeather() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('Location services are disabled.');
      return;
    }
    permission = await Geolocator.checkPermission();
    print(permission);
    if (permission == LocationPermission.denied) {
      await Geolocator.openAppSettings();
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        print('Location permission denied');
        await Geolocator.openAppSettings();
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      print('Location permission permanently denied');
      await Geolocator.openAppSettings();
      return;
    }
    final position=await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.low,
    );
    Networking networkinghelper= Networking('https://api.openweathermap.org/data/2.5/weather?lat=${position.latitude}&lon=${position.longitude}&appid=0466c85896d55a78accb0eeffc7fb070&units=metric');
    var weatherData =await networkinghelper.getData();
    return weatherData;
  }
  String getWeatherIcon(int temp) {
    if (temp >25) {
      return '☀️';
    } else if (temp >20) {
      return '☁️';
    } else if (temp < 10) {
      return '☃️';
    }
     // else if (temp < 10) {
     //   return '☃️';
    // } else if (temp< 800) {
    //   return '☔️🌫';
    // } else if (temp == 800) {
    //   return '☃️';
    // } else if (temp<= 804) {
    //   return '☁️';
    // }
      else {
      return '☔️';
    }
  }

  String getMessage(int temp) {
    if (temp > 25) {
      return "It's 🍦 time";
    } else if (temp > 20) {
      return "Time for shorts and 👕";
    } else if (temp < 10) {
      return "You'll need 🧣 and 🧤";
    } else {
      return "Bring a 🧥 just in case";
    }
  }

}


