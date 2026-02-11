import 'package:flutter/material.dart';

class SelfieVerfication extends StatefulWidget {
  const SelfieVerfication({super.key});

  @override
  State<SelfieVerfication> createState() => _SelfieVerficationState();
}

class _SelfieVerficationState extends State<SelfieVerfication> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: Text(
            'selfie verification',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color.fromRGBO(255, 255, 255, 1)),
          ),
          foregroundColor: Colors.white,
          backgroundColor: Color(0xFF6200EE),
          iconTheme:
              IconThemeData(color: Colors.white), // Set back button color
        ),
        body:  SingleChildScrollView(
          child: Column(
              children: [
                SizedBox(
                  height: 40,
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 500,
                      child: Image.asset(
                        "assets/selfie_frame.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                    Text(
                      'selfie verification',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(137, 137, 137, 1)),
                    ),
                  ],
                ),
                SizedBox(
                  height: 40,
                ),
                Container(
                  height: 100,
                  width: 500,
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                  child: ElevatedButton(
                    child: Container(
                      child: Text(
                        "submit",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color.fromRGBO(255, 255, 255, 1)),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF6200EE),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      elevation: 5,
                    ),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
        ),
        
      );
     
  }
}
