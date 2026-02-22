import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final GoogleMapController _googleMapController;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Home',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        trafficEnabled: true,
        zoomControlsEnabled: true,
        zoomGesturesEnabled: true,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        initialCameraPosition: CameraPosition(
          target: LatLng(23.811836296331975, 90.42267432230318),
          zoom: 18,
        ),
        onMapCreated: (GoogleMapController controller){
          _googleMapController = controller;
        },
        onTap: (LatLng latLng){
          print(latLng);
        },
        onLongPress: (LatLng latLng){
          print('Long Pressed on $latLng');
        },
        markers: <Marker>{
          Marker(
              markerId: MarkerId('Sultan Dain'),
              position: LatLng(23.811836296331975, 90.42267432230318),
              onTap: (){
                print('Tapped on Sultan Dain');
              },
              visible: true,
              icon: BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueAzure
              ),
              infoWindow: InfoWindow(
                title: 'Sultan Dain',
                onTap: (){},
              )
          ),
          Marker(
            markerId: MarkerId('Home'),
            position: LatLng(23.82368929496159, 90.43956577777863),
            onTap: (){
              print('Tapped on Ny Home');
            },
            visible: true,
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueViolet
            ),
            infoWindow: InfoWindow(
              title: 'My Home',
              onTap: (){},
            )
          ),
          Marker(
            markerId: MarkerId('Sunnydale School'),
            position: LatLng(23.824873489791607, 90.43620429933071),
            onTap: (){
              print('Tapped on Sunnydale School');
            },
            visible: true,
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueMagenta
            ),
            infoWindow: InfoWindow(
              title: 'Sunnydale School',
              onTap: (){},
            )
          ),
        },
        polylines: <Polyline>{
          Polyline(
            polylineId: PolylineId('Home-to-Sultan Dain'),
            points: [
              LatLng(23.811836296331975, 90.42267432230318),
              LatLng(23.82368929496159, 90.43956577777863),
              LatLng(23.824873489791607, 90.43620429933071)
            ],
            visible: true,
            color: Colors.red,
            width: 4,
            endCap: Cap.roundCap,
            startCap: Cap.roundCap,
            jointType: JointType.round,
            onTap: (){},
          ),
          Polyline(
            polylineId: PolylineId('Home-to-Sultan Dain-Sunnydale School'),
            points: [
              LatLng(23.811836323315575, 90.42267423123121),
              LatLng(23.824873489791607, 90.43620429933071)
            ],
            visible: true,
            color: Colors.blue,
            width: 4,
            endCap: Cap.roundCap,
            startCap: Cap.roundCap,
            jointType: JointType.round,
            onTap: (){},
          ),
        },
        circles:<Circle> {
          Circle(
            circleId: CircleId('Red-Zone'),
            center: LatLng(23.824873489791607, 90.43620429933071),
            radius: 200,
            strokeColor: Colors.red,
            strokeWidth: 4,
            fillColor: Colors.red.withAlpha(100),
            onTap: (){
              print('on tapped school zone');
            },
            consumeTapEvents: true,
          )
        },
        polygons: <Polygon>{
          Polygon(
            polygonId: PolygonId('Random Polygon'),
            points: [
              LatLng(23.818031019340857, 90.43441392481327),
              LatLng(23.819309735141207, 90.43775528669357),
              LatLng(23.818401231711366, 90.43881576508284),
              LatLng(23.819522904336132, 90.43510660529137),
              LatLng(23.817789935986703, 90.43672196567059),
              LatLng(23.818204930337387, 90.43761681765318),
            ],
            fillColor: Colors.blueGrey.withAlpha(100),
            strokeWidth: 4,
            strokeColor: Colors.blue,
            onTap: (){
              print('on tapped random polygon');
            },
            consumeTapEvents: true
          )
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            onPressed: () {
              // _googleMapController.moveCamera(
              //   CameraUpdate.newCameraPosition(
              //     CameraPosition(
              //       target: LatLng(23.82368929496159, 90.43956577777863),
              //       zoom: 16,
              //     ),
              //   ),
              // );
              _googleMapController.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(
                    target: LatLng(23.82368929496159, 90.43956577777863),
                    zoom: 16,
                  ),
                ),
              );
            } ,
            child: Icon(Icons.my_location),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _googleMapController.dispose();
    super.dispose();
  }
}
