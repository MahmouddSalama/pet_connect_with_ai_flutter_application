
import 'package:flutter/material.dart';

import '../../consts_statics/colors.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: KprimaryColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Pet Connection Application Info",
          style: TextStyle(
              fontSize: 22, fontFamily: "Pacifico", color: Colors.white),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          children: [

             SizedBox(height: 10),
             Text('''
The motivation behind PetConnect stems from the various difficulties that pet owners face in 
their daily responsibilities related to pet care. These challenges encompass ensuring effective 
socialization, finding trustworthy veterinary services, and managing the emotional distress of 
a lost pet. Existing solutions typically tackle these issues in a piecemeal manner, with apps that 
focus solely on specific areas like socialization or healthcare, rather than providing a cohesive 
experience. Moreover, many current platforms do not take full advantage of advanced 
technologies, such as AI, which could greatly enhance the process of locating lost pets. By 
identifying these shortcomings, PetConnect seeks to establish a comprehensive and integrated 
platform that unifies all facets of pet care. 
             ''' ,style: TextStyle(
                fontSize: 16,
                wordSpacing: 2,
              ),
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 10),

          ],
        ),
      ),
    );
  }
}
