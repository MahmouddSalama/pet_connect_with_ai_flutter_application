import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mopile_app/screens/pet_finder/searched_posted.dart';
import 'package:mopile_app/services/post_services.dart';
import 'package:mopile_app/widgets/custome_button.dart';
import 'package:uuid/uuid.dart';

import '../../consts_statics/colors.dart';
import '../../functions/get_image.dart';
import '../../functions/get_size.dart';
import '../../models/post_model.dart';
import '../../models/search_model.dart';
import '../../services/post_requests.dart';
import '../../services/search_services.dart';
import '../../widgets/add_button.dart';
import '../../widgets/custome_text_filed.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  File? image;
  List<String> colorList = <String>[
    'Color',
    'white',
    'black',
    'orange',
    'grey'
  ];
  String colorValue = 'Color';
  List<String> genderList = <String>[
    'Gender',
    'Male',
    'Female',
    "i don't know"
  ];
  String genderValue = 'Gender';
  List<String> hairList = <String>['Cat hair', 'no hair', 'small', 'medium', 'dense'];
  String hairValue = 'Cat hair';
  List<String> sizeList = <String>['Cat size', 'small', 'medium', 'dense'];
  String sizeValue = 'Cat size';
  List<String> cat_eye_colorsList = <String>[
    "cat eye colors",
    "Yellow",
    "Green",
    "Blue",
    "Copper",
    "Hazel",
    "Odd-Eyed",
    "Red-Pink (Albino)"
  ];
  String cat_eye_colorsValue = 'cat eye colors';
  List<String> cat_breedsList = <String>[
    'cat breeds',
    'Persian',
    'Siamese',
    'Maine Coon',
    'Bengal',
    'British Shorthair',
    'Abyssinian',
    'Sphynx',
    'Scottish Fold',
    'Burmese'
  ];
  String cat_breedsValue = 'cat breeds';
  List<String> diseaseList = <String>[
    'Does the pet have any distinctive? \nfeature (e.g. missing body part)',
    'No',
    'Yes',
    "I Don't Know"
  ];
  String diseaseValue ='Does the pet have any distinctive? \nfeature (e.g. missing body part)';
  List<String> saudiCitiesList = <String>[
    'City','Riyadh', 'Jeddah', 'Mecca', 'Medina', 'Dammam', 'Taif', 'Khobar', 'Abha', 'Tabuk', 'Yanbu', 'Najran',
    'Hail', 'Al Bahah', 'Jizan', 'Arar', 'Sakaka', 'Buraidah', 'Khamis Mushait', 'Dhahran',
  ];

  String selectedCity = 'City'; // Default selected value
  double long=0.0;
  double late=0.0;
  var outcome=[];
  bool loading = false;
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

  TextEditingController placeController = TextEditingController();
  TextEditingController radiusController = TextEditingController();
  TextEditingController diseaseController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final User? auth = FirebaseAuth.instance.currentUser;
    CollectionReference<Map<String, dynamic>> data =
    FirebaseFirestore.instance.collection('Users');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Search For lost Pet",
          style: TextStyle(
            fontFamily: "Pacifico",
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [


              Container(
                width: GetSize.getWidth(context) * .96,
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: KButtonColor)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: colorValue,
                    icon: Icon(
                      Icons.arrow_downward,
                      color: KButtonColor,
                    ),
                    elevation: 16,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        colorValue = value!;
                      });
                    },
                    items:
                    colorList.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: GetSize.getWidth(context) * .96,
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: KButtonColor)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: genderValue,
                    icon: Icon(
                      Icons.arrow_downward,
                      color: KButtonColor,
                    ),
                    elevation: 16,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        genderValue = value!;
                      });
                    },
                    items: genderList
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: GetSize.getWidth(context) * .96,
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: KButtonColor)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: cat_breedsValue,
                    icon: Icon(
                      Icons.arrow_downward,
                      color: KButtonColor,
                    ),
                    elevation: 16,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (String? value) {
                      //This is called when the user selects an item.
                      setState(() {
                        cat_breedsValue = value!;
                      });
                    },
                    items: cat_breedsList
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Row(
                          children: [
                            SizedBox(
                                width: 30,
                                height: 30,
                                child: Image.asset(
                                  "assets/images/${value}.jpeg",
                                  fit: BoxFit.fill,
                                )),
                            SizedBox(
                              width: 30,
                            ),
                            Text(value),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: GetSize.getWidth(context) * .96,
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: KButtonColor)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: hairValue,
                    icon: Icon(
                      Icons.arrow_downward,
                      color: KButtonColor,
                    ),
                    elevation: 16,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        hairValue = value!;
                      });
                    },
                    items:
                    hairList.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child:  Row(
                          children: [
                            SizedBox(
                                width: 30,
                                height: 30,
                                child: Image.asset(
                                  "assets/images/${value} h.jpeg",
                                  fit: BoxFit.fill,
                                )),
                            SizedBox(
                              width: 30,
                            ),
                            Text(value),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: GetSize.getWidth(context) * .96,
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: KButtonColor)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: sizeValue,
                    icon: Icon(
                      Icons.arrow_downward,
                      color: KButtonColor,
                    ),
                    elevation: 16,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        sizeValue = value!;
                      });
                    },
                    items:
                    sizeList.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child:Row(
                          children: [
                            SizedBox(
                                width: 30,
                                height: 30,
                                child: Image.asset(
                                  "assets/images/${value} s.jpeg",
                                  fit: BoxFit.fill,
                                )),
                            SizedBox(
                              width: 30,
                            ),
                            Text(value),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: GetSize.getWidth(context) * .96,
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: KButtonColor)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: cat_eye_colorsValue,
                    icon: Icon(
                      Icons.arrow_downward,
                      color: KButtonColor,
                    ),
                    elevation: 16,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        cat_eye_colorsValue = value!;
                      });
                    },
                    items: cat_eye_colorsList
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child:  Row(
                          children: [
                            SizedBox(
                                width: 30,
                                height: 30,
                                child: Image.asset(
                                  "assets/images/${value}.jpeg",
                                  fit: BoxFit.fill,
                                )),
                            SizedBox(
                              width: 30,
                            ),
                            Text(value),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: GetSize.getWidth(context) * .96,
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: KButtonColor)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: diseaseValue,
                    icon: Icon(
                      Icons.arrow_downward,
                      color: KButtonColor,
                    ),
                    elevation: 16,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        diseaseValue = value!;
                      });
                    },
                    items: diseaseList
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child:value==diseaseList[0]? Row(
                          children: [
                            SizedBox(
                                width: 30,
                                height: 30,
                                child: Image.asset(
                                  "assets/images/Does the pet have any distinctive.jpeg",
                                  fit: BoxFit.fill,
                                )),
                            SizedBox(
                              width: 30,
                            ),
                            Text(value,style: TextStyle(fontSize: 12),),
                          ],
                        ): Text(value),
                      );
                    }).toList(),
                  ),
                ),
              ),
              SizedBox(height: 10),
              diseaseValue == 'Yes'
                  ? CustumeTextField(
                textEditingController: diseaseController,
                validetor: (v) {},
                ispass: false,
                maxline: 2,
                labelText: 'If Yes, Explain The Disease',
              )
                  : SizedBox(),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: GetSize.getWidth(context) * .96,
                height: 70,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: KButtonColor)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: selectedCity,
                    icon: Icon(
                      Icons.arrow_downward,
                      color: KButtonColor,
                    ),
                    elevation: 16,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        selectedCity = value!;
                      });
                    },
                    items:
                    saudiCitiesList.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: () async {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          child: Container(
                            height: GetSize.getHight(context) * .6,
                            child: Column(
                              children: [
                                Container(
                                  width: GetSize.getWidth(context) * 0.9,
                                  height: GetSize.getHight(context) * 0.5,
                                  color: Colors.orange,
                                  child: _currentLocation == null
                                      ? Center(
                                      child: CircularProgressIndicator())
                                      : GoogleMap(
                                    onTap: (v) {
                                      placeController.text =
                                      '${v.longitude} , ${v.latitude} ';
                                      long=v.longitude;
                                      late=v.latitude;
                                      setState(() {});
                                    },
                                    onMapCreated: (controller) {
                                      setState(() {
                                        _mapController = controller;
                                      });
                                    },
                                    initialCameraPosition: CameraPosition(
                                      target: _currentLocation!,
                                      zoom: 15,
                                    ),
                                    markers: _markers,
                                  ),
                                ),
                                FloatingActionButton(
                                  onPressed: _getCurrentLocation,
                                  child: Icon(Icons.my_location),
                                ),
                              ],
                            ),
                          ),
                        );
                      });
                },

                child: CustumeTextField(
                  textEditingController: placeController,
                  labelText: "Location",
                  keyboardType: TextInputType.name,
                  ispass: false,
                  enabled: false,
                  validetor: (value) {
                    if (value.isEmpty) {
                      return 'Please enter a place';
                    }
                    if (value.isEmpty) {
                      return 'Enter valid place';
                    }
                    return null; // Validation passed
                  },
                  hint: "place name",
                ),
              ),
              CustumeTextField(
                textEditingController: radiusController,
                labelText: "Radius For Searching",
                keyboardType: TextInputType.number,
                ispass: false,

                validetor: (value) {
                  if (value.isEmpty) {
                    return 'Please enter a Radius';
                  }

                  return null; // Validation passed
                },
                hint: "500",
              ),
              loading==false?  CustomButton(
                  function: () async {
                    SearchModel model = SearchModel(
                      city: selectedCity,
                      color: colorValue,
                      gender: genderValue,
                      breeds: cat_breedsValue,
                      long: _currentLocation!.longitude,
                      late: _currentLocation!.latitude,
                      radius: double.parse(radiusController.text),
                      size: sizeValue,
                      distinctive: diseaseValue=='No'?false :true,
                      eyeColor: cat_eye_colorsValue,
                      hair: hairValue
                    );
                    outcome =  await SearchService().filterPet(model);
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return SearchedPosted(outcom: outcome,);
                    }));
                  },
                  text: 'Search'):CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }

  void addPost({required PostModel post}) async {
    loading = true;
    setState(() {});
    await PostSErvices.uploadPost(post);
    await PostService().addPet(post);
    showSnackBar(context, 'Post added Succefuly');
    loading = false;
    genderValue = 'Gender';
    colorValue = 'Color';
    hairValue = 'Cat hair';
    sizeValue = 'Cat size';
    cat_eye_colorsValue = 'cat eye colors';
    cat_breedsValue = 'cat breeds';
    diseaseValue = 'Does the pet have any distinctive? \nfeature (e.g. missing body part)';
    selectedCity='City';
    setState(() {});
  }
}
