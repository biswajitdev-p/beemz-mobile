
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../customclasses.dart/customrow.dart';
import 'Setting.dart';

class AppSettingScreen extends StatefulWidget {
  const AppSettingScreen({super.key});

  @override
  State<AppSettingScreen> createState() => _AppSettingScreenState();
}

class _AppSettingScreenState extends State<AppSettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Icon(
            Icons.arrow_back,
            color: Color.fromRGBO(255, 255, 255, 1),
          ),
        ),
        title: Text(
          'app settings',
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color.fromRGBO(255, 255, 255, 1)),
        ),
        foregroundColor: Colors.white,
        backgroundColor: Color.fromRGBO(98,0,238,1),
        // Set app bar background color
        iconTheme: IconThemeData(color: Colors.white), // Set back button color
      ), 
body: Column(children: [
    SizedBox(
                height: 10,
              ), 
CustomRow(leading: AssetImage('assets/location3.png'), title: 'location', fontsize:14,
color: Color.fromRGBO(255, 115, 2, 1),),


CustomRow(leading: AssetImage('assets/visibility.png'), title: 'visibility', fontsize:14,
color: Color.fromRGBO(64, 78, 255, 1),),


CustomRow(leading: AssetImage('assets/chat3.png'), title: 'chat', fontsize:14,
color: Color.fromRGBO(0, 207, 115, 1),),


CustomRow(leading: AssetImage('assets/designation.png'), title: 'designation', fontsize:14,
color: Color.fromRGBO(241, 82, 255, 1),),


CustomRow(leading: AssetImage('assets/share.png'), title: 'ride share settings', fontsize:14,
onTap: () {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Setting(),));
},
color: Color.fromRGBO(76, 201, 228, 1),),

],),




    );
  }
}
