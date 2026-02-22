import 'package:flutter/material.dart';
import 'package:ostad_flutter_13_google_map/home_screen.dart';

void main(){
  runApp(GoogleMapsDemo());
}

class GoogleMapsDemo extends StatelessWidget {
  const GoogleMapsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

//google_maps_flutter package | Displaying basic map | Custom markers on map | Polylines for routes
//
