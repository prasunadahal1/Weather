import 'package:flutter/material.dart';

class CityScreen extends StatefulWidget {
  const CityScreen({super.key});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  String cityName = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration:  BoxDecoration(
          image: DecorationImage(
            image: NetworkImage('https://www.solidbackgrounds.com/images/4096x2304/4096x2304-french-sky-blue-solid-color-background.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        constraints: BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon:  Icon(
                    Icons.arrow_back_ios,color: Colors.lightBlue.shade100,
                    size: 40,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
               SizedBox(height: 150),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TextFormField(
                  onChanged: (value){
                    cityName=value;
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.location_city ,color: Colors.lightBlue.shade200),
                    hintText: 'Enter City Name',
                    filled: true,
                   // icon:Icon(Icons.location_city,color: Colors.lightBlue.shade50,size: 35),
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, cityName);
                },
                child: Text(
                  'Get Weather',
                  style: TextStyle(fontSize: 15,color:Colors.lightBlue.shade400),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}