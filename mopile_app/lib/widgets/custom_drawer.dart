
import 'package:flutter/material.dart';
import 'package:mopile_app/screens/user_screens/home.dart';
import 'package:mopile_app/screens/user_screens/view_my_posts.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../consts_statics/colors.dart';
import '../screens/shared_screens/info_screens.dart';
import '../screens/shared_screens/profile_screen.dart';

import '../screens/pet_finder/search_screen.dart';

import '../services/auth_services.dart';
import 'auth_head.dart';
import 'drawer_tile.dart';

class CustomDrawer extends StatefulWidget {
  final String name;
  CustomDrawer({
    required this.name,
    super.key,
  });

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {

  String? userType = null;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserInfo();
  }

  void getUserInfo() async {
    // TODO: implement initState
    super.initState();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userType = prefs.getString('userType') ?? "Pet Owner";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {


    return Drawer(
      backgroundColor: KprimaryColor,
      child: Column(
        children: [
          AuthHead(name: ""),
          Divider(color: Colors.white70),
          DrawerTile(
            text: 'Profile',
            iconData: Icons.person,
            function: () {
                Navigator.push(context, MaterialPageRoute(builder: (context){
                  return ProfileScreen(name: widget.name,);
                }));
              // },
            }
          ),
          DrawerTile(
            text:'Home',
            iconData: Icons.home,
            function: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return UserHomeScreen();
              }));
            },
          ),
        if(userType != "Pet Owner")  DrawerTile(
            text:'Search for pet',
            iconData: Icons.search,
            function: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return SearchScreen();
              }));
            },
          ),
          if(userType == "Pet Owner")  DrawerTile(
            text:'View My Posts',
            iconData: Icons.grid_4x4_rounded,
            function: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return ViewMyPosts();
              }));
            },
          ),
          DrawerTile(
            text:'App Info',
            iconData: Icons.info,
            function: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return InfoScreen();
              }));
            },
          ),
          Spacer(flex: 3),
          DrawerTile(
            text: 'LogOut',
            iconData: Icons.logout,
            function: (){
              // LogOut from firebase
             Auth.logOut(context);

            },
          ),
          Spacer(flex: 1),
        ],
      ),
    );
  }
}