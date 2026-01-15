import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mopile_app/models/post_model.dart';
import 'package:mopile_app/screens/shared_screens/chat_screen.dart';
import 'package:mopile_app/screens/user_screens/add_post.dart';
import 'package:mopile_app/screens/pet_finder/search_screen.dart';
import '../../consts_statics/colors.dart';
import '../../functions/get_size.dart';

import '../../widgets/add_button.dart';
import '../../widgets/custom_drawer.dart';

class UserHomeScreen extends StatefulWidget {
  UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  GoogleMapController? _mapController;

  LatLng? _currentLocation;

  final Set<Marker> _markers = {};

  Future<void> _getCurrentLocation() async {
    // Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled
      return;
    }

    // Check and request location permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are permanently denied
      return;
    }

    // Get current location
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Update the map with the current location
    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);
      _markers.add(
        Marker(
          markerId: MarkerId("currentLocation"),
          position: _currentLocation!,
          infoWindow: InfoWindow(title: "You are here!"),
        ),
      );
    });

    // Move the camera to the current location
    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(_currentLocation!, 15),
    );
  }

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    final User? auth = FirebaseAuth.instance.currentUser;
    CollectionReference<Map<String, dynamic>> data =
    FirebaseFirestore.instance.collection('posts');
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text("Home",
            style: TextStyle(
              fontFamily: "Pacifico",
            )),
        actions: [
          IconButton(
              onPressed: () {}, icon: Image.asset("assets/images/logo.png")),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 6),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: data.snapshots(),
              builder: (context, snapshot) {
                List<PostModel> list =[];
                if (snapshot.hasData){

                  snapshot.data!.docs.forEach((doc) {
                    list.add(PostModel.fromJson(doc.data() as Map<String, dynamic>));

                  });
                  return Padding(
                    padding: const EdgeInsets.all(6),
                    child: ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: GestureDetector(
                          child: Container(
                            //height: GetSize.getHight(context) * 0.36,
                            decoration: BoxDecoration(
                                border: Border.all(color: KprimaryColor),
                                borderRadius: BorderRadius.circular(10)),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          buildRow('Color', '${list[index].color}'),
                                          buildRow('Gender', '${list[index].gender}'),
                                          buildRow('cat breeds', '${list[index].breeds}'),
                                          buildRow('Cat hair', '${list[index].hair}'),
                                          buildRow('Cat Size', '${list[index].size}'),
                                          buildRow('Cat Ayes Color', '${list[index].eye_color}'),
                                          buildRow('Cat disease', '${list[index].disease}'),
                                        ],
                                      ),
                                      Spacer(),
                                      TextButton(
                                          onPressed: () async {
                                            _currentLocation = LatLng(list[index].long,list[index].late);
                                            _markers.add(
                                              Marker(
                                                markerId: MarkerId("currentLocation"),
                                                position: _currentLocation!,
                                                infoWindow: InfoWindow(title: "You are here!"),
                                              ),
                                            );
                                            setState(() {});
                                            showDialog(
                                                context: context,
                                                builder: (context) {
                                                  return Dialog(
                                                    child: Container(
                                                      height:
                                                      GetSize.getHight(context) *
                                                          .6,
                                                      child: Column(
                                                        children: [
                                                          Container(
                                                            width: GetSize.getWidth(
                                                                context) *
                                                                0.9,
                                                            height: GetSize.getHight(
                                                                context) *
                                                                0.5,
                                                            color: Colors.orange,
                                                            child: _currentLocation ==
                                                                null
                                                                ? Center(
                                                                child:
                                                                CircularProgressIndicator())
                                                                : GoogleMap(
                                                              onTap: (v) {},
                                                              onMapCreated:
                                                                  (controller) {
                                                                setState(() {
                                                                  _mapController =
                                                                      controller;
                                                                });
                                                              },
                                                              initialCameraPosition:
                                                              CameraPosition(
                                                                target:
                                                                _currentLocation!,
                                                                zoom: 15,
                                                              ),
                                                              markers: _markers,
                                                            ),
                                                          ),
                                                          FloatingActionButton(
                                                            onPressed:(){
                                                              _getCurrentLocation();
                                                              setState(() {

                                                              });
                                                            },

                                                            child: Icon(
                                                                Icons.my_location),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                });
                                          },
                                          child: Text("See Laocation"))
                                    ],
                                  ),
                                  SizedBox(
                                    height: GetSize.getHight(context) * .25,
                                    width: GetSize.getWidth(context),
                                    child: Image.network(
                                      list[index].imageUrl,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Center(child: IconButton(onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context){
                                      return ChatScreen(id: snapshot.data!.docs[index].id,);
                                    }));
                                  }, icon: Icon(Icons.chat_outlined)))
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }else{
                  return Center(child: CircularProgressIndicator(color: Colors.black,),);

                }
              }
            ),
          ),
        ],
      ),
      floatingActionButton: Builder(
        builder: (ctx) {
          return AddButton(
            function: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return AddPostScreen();
              }));
            },
            iconData: Icons.post_add,
          );
        },
      ),
      drawer: CustomDrawer(
        name: '',
      ),
    );
  }

  Row buildRow(text1, text2) {
    return Row(
      children: [
        Text(
          "$text1 : ",
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          "$text2",
          style: TextStyle(),
        ),
      ],
    );
  }
}
