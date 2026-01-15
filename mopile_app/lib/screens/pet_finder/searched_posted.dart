import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mopile_app/models/post_model.dart';
import 'package:mopile_app/models/search_output_model.dart';

import '../../consts_statics/colors.dart';
import '../../functions/get_size.dart';
import '../shared_screens/chat_screen.dart';
class SearchedPosted extends StatefulWidget {
  final List outcom;
  const SearchedPosted({super.key,required this.outcom});

  @override
  State<SearchedPosted> createState() => _SearchedPostedState();
}

class _SearchedPostedState extends State<SearchedPosted> {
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
    List<SearchOutputModel> list=[];
    print(widget.outcom);
    // for ( int i = 0 ;i<= widget.outcom.length;i++){
    // list.add(SearchOutputModel.fromJson(widget.outcom[i]));
    // }
    widget.outcom.forEach((doc) {
      list.add(SearchOutputModel.fromJson(doc));
    });
    setState(() {

    });
    print(list.length);
    final User? auth = FirebaseAuth.instance.currentUser;
    CollectionReference<Map<String, dynamic>> data =
    FirebaseFirestore.instance.collection('posts');
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text("Searched Posts",
            style: TextStyle(
              fontFamily: "Pacifico",
            )),
        actions: [
          IconButton(
              onPressed: () {}, icon: Image.asset("assets/images/logo.png")),
        ],
      ),
      body:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount:list.length,
          itemBuilder: (context,i){
            print(list.length.toString()+'------------------->');
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: StreamBuilder<QuerySnapshot>(
                stream: data.where('postid',isEqualTo: list[0].postId).snapshots(),
                builder: (context, snapshot) {
                  if(snapshot.hasData){
                    PostModel postModel = PostModel.fromJson(snapshot.data!.docs[0]);
                    return GestureDetector(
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

                                      buildRow('Color', '${postModel.color}'),
                                      buildRow('Gender', '${postModel.gender}'),
                                      buildRow('cat breeds', '${postModel.breeds}'),
                                      buildRow('Cat hair', '${postModel.hair}'),
                                      buildRow('Cat Size', '${postModel.size}'),
                                      buildRow('Cat Ayes Color', '${postModel.eye_color}'),
                                      buildRow('Cat disease', '${postModel.disease}'),
                                    ],
                                  ),
                                  Spacer(),
                                  TextButton(
                                      onPressed: () async {
                                        _currentLocation = LatLng(postModel.long,postModel.late);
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
                              SizedBox(height:10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  buildRow('similarity', '${list[i].similarity} %'),
                                  buildRow('distance', '${list[i].distance_km} KM'),
                                ],
                              ),
                              SizedBox(height:10),
                              SizedBox(
                                height: GetSize.getHight(context) * .25,
                                width: GetSize.getWidth(context),
                                child: Image.network(postModel.imageUrl,
                                  fit: BoxFit.fill,
                                ),
                              ),

                              Center(child: IconButton(onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context){
                                  return ChatScreen(id: list[i].postId,);
                                }));
                              }, icon: Icon(Icons.chat_outlined)))
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                else{
                    return Center(child: CircularProgressIndicator(color: Colors.black,),);
                  }
                }
              ),
            );

          },
        ),
      ),
    );
  }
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