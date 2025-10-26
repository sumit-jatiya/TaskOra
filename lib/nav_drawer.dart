
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NavDrawer extends StatefulWidget {
  const NavDrawer({super.key});

  @override
  State createState() => _NavDrawerState();
}

class _NavDrawerState extends State<NavDrawer> {

  @override
  Widget build(BuildContext context) {

    return Drawer(
      shape: InputBorder.none,
      child: ListView(
        children: <Widget>[
          DrawerHeader(
            decoration:const  BoxDecoration(
              color:  Colors.deepOrange
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('TaskOra' ,style: TextStyle(color:Colors.white,fontWeight: FontWeight.bold,fontSize: 24),),
                    Text('Stay connected with us!' ,style: TextStyle(color:Colors.white,fontWeight: FontWeight.w300,fontSize: 16),),

                  ],
                )

              ],), ),

          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  const Icon(Icons.facebook_outlined,color: Colors.deepOrange,size: 35,),
                  const Icon(Icons.telegram,color: Colors.deepOrange,size: 35,),
                  const Icon(FontAwesomeIcons.youtube,color: Colors.deepOrange,size: 35,),
                  const Icon(FontAwesomeIcons.twitter,color: Colors.deepOrange,size: 35,),
                  const Icon(FontAwesomeIcons.instagram,color: Colors.deepOrange,size: 35,),

                ],

              ),
              Divider(color: Colors.deepOrange),
       //Share
       Padding(
         padding: const EdgeInsets.only(left: 5),
         child: Row(
           children: [
             const Icon(Icons.share,color: Colors.deepOrange,),
             SizedBox(width: 10,),
             const Text("Share App"),
           ],

         ),
       ),
              Divider(color: Colors.deepOrange),
              //Apps
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [
                    const Icon(Icons.apps,color: Colors.deepOrange,),
                    SizedBox(width: 10,),
                    const Text("Our More Apps"),
                  ],

                ),
              ),
              //Rate Us
              Divider(color: Colors.deepOrange,),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [
                    const Icon(Icons.star_rate_sharp,color: Colors.deepOrange,),
                    SizedBox(width: 10,),
                    const Text("Rate Us"),
                  ],

                ),
              ),
              //Privacy Policy
              Divider(color: Colors.deepOrange,),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [
                    const Icon(Icons.policy,color: Colors.deepOrange,),
                    SizedBox(width: 10,),
                    const Text("Privacy Policy"),
                  ],

                ),
              ),
              //Disclaimer
              Divider(color: Colors.deepOrange,),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [
                    const Icon(Icons.security,color: Colors.deepOrange,),
                    SizedBox(width: 10,),
                    const Text("Disclaimer"),
                  ],

                ),
              ),
              //Website
              Divider(color: Colors.deepOrange,),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [

                    const Icon(Icons.lens_blur_sharp,color: Colors.deepOrange,),
                    SizedBox(width: 10,),
                    const Text("Visit our Website"),
                  ],

                ),
              ),
              Divider(color: Colors.deepOrange,),
            ],
          ),





        ],
      ),
    );
  }


}