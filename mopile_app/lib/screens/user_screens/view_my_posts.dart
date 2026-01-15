

import 'package:flutter/material.dart';
import 'package:mopile_app/screens/pet_finder/search_screen.dart';





import '../../consts_statics/colors.dart';
import '../../functions/get_size.dart';
import '../../widgets/add_button.dart';



class ViewMyPosts extends StatelessWidget {


  ViewMyPosts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        elevation: 0,
        centerTitle: true,
        title: Text("View Posts",
            style: TextStyle(
              fontFamily: "Pacifico",
            )),

      ),
      body: Column(
        children: [
          SizedBox(height: 6),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: ListView.builder(
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: GestureDetector(
                    child: Container(
                      //height: GetSize.getHight(context) * 0.36,
                      decoration:
                      BoxDecoration(border: Border.all(color: KprimaryColor),borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Caption ",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Found! 🐾 This sweet pet seemed a little lost and is safe with me now. If this is your furry friend, please reach out with a description to confirm ownership. Let’s get them home!",
                            ),
                            SizedBox(
                              height: GetSize.getHight(context) * .25,
                              width: GetSize.getWidth(context),
                              child: Image.asset(
                                "assets/images/cat.jpg",
                                fit: BoxFit.fill,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                IconButton(onPressed: (){}, icon: Icon(Icons.comment)),
                                IconButton(onPressed: (){}, icon: Icon(Icons.edit)),
                                IconButton(onPressed: (){}, icon: Icon(Icons.delete)),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Builder(
        builder: (ctx){
          return AddButton(function: (){
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return SearchScreen();
            }));
          },iconData: Icons.search_off_outlined,);
        },
      ),

    );
  }
}
