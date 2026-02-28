import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ostad_flutter_13_google_map/location_service.dart';

class MyLocationScreen extends StatefulWidget {
  const MyLocationScreen({super.key});

  @override
  State<MyLocationScreen> createState() => _MyLocationScreenState();
}

class _MyLocationScreenState extends State<MyLocationScreen> {
  Position? _currentLocation;
  StreamSubscription? _locationSubscriber;
  final LocationService _locationService = LocationService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'My Location',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold
            ),
          ),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'My Current Location $_currentLocation',
              textAlign: TextAlign.center,
            ),
            FilledButton(
              onPressed: _getCurrentLocation,
              child: Text('Get My Location'),
            ),
            FilledButton(
              onPressed: _listenCurrentLocation,
              child: Text('Listen My Current Location'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _getCurrentLocation() async {
    _currentLocation = await _locationService.getCurrentLocation();
    setState(() {

    });
    // _locationService.handleLocationPermission(
    //   onSuccess: () async {
    //     Position position =
    //         await Geolocator.getCurrentPosition();
    //     print(position);
    //     _currentLocation = position;
    //     setState(() {});
    //   },
    // );
  }

  Future<void> _listenCurrentLocation() async {
    //check if user permission is given
    _locationService.handleLocationPermission(
      onSuccess: () {
        //then got the location
        _locationSubscriber =
            Geolocator.getPositionStream(
              locationSettings: LocationSettings(
                accuracy: LocationAccuracy.best,
                distanceFilter: 2,
                timeLimit: Duration(seconds: 10),
              ),
            ).listen((position) {
              print(position);
              _currentLocation = position;
              setState(() {});
            });
      },
    );
  }


  @override
  void dispose() {
    // TODO: implement dispose
    _locationSubscriber?.cancel();
    super.dispose();
  }

  // Future<void> _getCurrentLocation() async {
  //   //check if user permission is given
  //   final LocationPermission locationPermission =
  //   await Geolocator.checkPermission();
  //   if (_isPermissionEnabled(locationPermission)) {
  //     //check, is user GPS service enabled
  //     final bool isGpsEnabled = await Geolocator.isLocationServiceEnabled();
  //     if(isGpsEnabled){
  //       //then get the location
  //       Position position = await Geolocator.getCurrentPosition();
  //       print(position);
  //       _currentLocation = position;
  //       setState(() {
  //
  //       });
  //     }else{
  //       // if not, then open the location setting
  //       await Geolocator.openLocationSettings();
  //     }
  //   }else{
  //     //if not, then ask for permission
  //     final LocationPermission permission =
  //     await Geolocator.requestPermission();
  //     if(!_isPermissionEnabled(permission)){
  //       _getCurrentLocation();
  //     }
  //   }
  //
  // }
  //
  // Future<void> _listenCurrentLocation() async {
  //   //check if user permission is given
  //   final LocationPermission locationPermission =
  //   await Geolocator.checkPermission();
  //   if (_isPermissionEnabled(locationPermission)) {
  //     //check, is user GPS service enabled
  //     final bool isGpsEnabled = await Geolocator.isLocationServiceEnabled();
  //     if(isGpsEnabled){
  //       //then get the location
  //       _locationSubscriber= Geolocator.getPositionStream(
  //           locationSettings: LocationSettings(
  //               accuracy: LocationAccuracy.best,
  //               distanceFilter: 2,
  //               timeLimit: Duration(seconds: 10)
  //           )
  //       ).listen((position){
  //         print(position);
  //         _currentLocation = position;
  //         setState(() {
  //
  //         });
  //       });
  //     }else{
  //       // if not, then open the location setting
  //       await Geolocator.openLocationSettings();
  //     }
  //   }else{
  //     //if not, then ask for permission
  //     final LocationPermission permission =
  //     await Geolocator.requestPermission();
  //     if(!_isPermissionEnabled(permission)){
  //       _getCurrentLocation();
  //     }
  //   }
  //
  // }
  //
  // bool _isPermissionEnabled(LocationPermission locationPermission) {
  //   return locationPermission == LocationPermission.whileInUse ||
  //       locationPermission == LocationPermission.always;
  // }
  // @override
  // void dispose() {
  //   // TODO: implement dispose
  //   _locationSubscriber?.cancel();
  //   super.dispose();
  // }
}
