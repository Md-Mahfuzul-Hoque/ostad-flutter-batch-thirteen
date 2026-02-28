import 'package:flutter/material.dart';
import 'package:ostad_flutter_13_google_map/home_screen.dart';
import 'package:ostad_flutter_13_google_map/my_location_screen.dart';

void main(){
  runApp(GoogleMapsDemo());
}

class GoogleMapsDemo extends StatelessWidget {
  const GoogleMapsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyLocationScreen(),
    );
  }
}

//google_maps_flutter package | Displaying basic map | Custom markers on map | Polylines for routes
//
