import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HomeAddress extends StatefulWidget {
  const HomeAddress({super.key});

  @override
  State<HomeAddress> createState() => _HomeAddressState();
}

class _HomeAddressState extends State<HomeAddress> {
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return MaterialApp(
      // Wrap your app with MaterialApp
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: Text(
            'home address',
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
        body: SingleChildScrollView(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              SizedBox(
                height: 15,
                width: double.infinity,
              ),
              Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: 15),
                    child: Text(
                      textAlign: TextAlign.start,
                      'select location on map first and then modify , if needed',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(0, 0, 0, 1)),
                    ),
                  )),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 80,
                        width: mq.width * 0.9,
                        // color: Colors.indigo,
                      ),
                      Positioned(
                        bottom: 0,
                        child: Container(
                          height: 65,
                          width: mq.width * 0.9,
                          // color: Colors.amber,
                          child: TextFormField(
                            cursorHeight: 25,
                            cursorColor: Color.fromRGBO(185, 185, 185, 1),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(185, 185, 185, 1))),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(185, 185, 185, 1))),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(185, 185, 185, 1))),
                              isDense: true,
                              contentPadding:
                                  EdgeInsets.fromLTRB(10, 30, 5, 25),
                              hintText: 'home address',
                              hintStyle: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromRGBO(218, 218, 218, 1)),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        child: Container(
                          height: 20,
                          // width: 100,
                          alignment: Alignment.center,
                          color: Colors.white,
                          child: Row(
                            children: [
                              Text(
                                'home address',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(98, 0, 238, 1),
                                    fontFamily: 'Inter'),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    color: Colors.white,
                    border: Border.all(
                        color: Color.fromRGBO(98, 0, 238, 1),
                      ), // Add border here
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shadowColor: Colors.black,
                      elevation: 4.0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      minimumSize: Size(380, 50),
                    ),
                    onPressed: () {},
                    child: Text(
                      'select address from map',
                      
                         style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(98, 0, 238, 1)),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                child: Image.asset(
                  "assets/mapimg.png",
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Column(
                children: [
                  Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 15),
                        child: Text(
                          'travelling/ temp address',
                         
                         style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(0, 0, 0, 1)),
                        ),
                      )),
                  Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 15),
                        child: Text(
                          'update daily when travelling away from house',
                         
                         style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(118, 118, 118,  1)),
                        ),
                      )),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 80,
                        width: mq.width * 0.9,
                        // color: Colors.indigo,
                      ),
                      Positioned(
                        bottom: 0,
                        child: Container(
                          height: 65,
                          width: mq.width * 0.9,
                          // color: Colors.amber,
                          child: TextFormField(
                            cursorHeight: 25,
                            cursorColor: Color.fromRGBO(185, 185, 185, 1),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(185, 185, 185, 1))),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(185, 185, 185, 1))),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(185, 185, 185, 1))),
                              isDense: true,
                              contentPadding:
                                  EdgeInsets.fromLTRB(10, 30, 5, 25),
                              hintText: 'travelling/temp address',
                              hintStyle: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromRGBO(218, 218, 218, 1)),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        child: Container(
                          height: 20,
                          // width: 100,
                          alignment: Alignment.center,
                          color: Colors.white,
                          child: Row(
                            children: [
                              Text(
                                'travelling/temp address',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(98, 0, 238, 1),
                                    fontFamily: 'Inter'),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                        color: Color(0xFF6200EE),
                        ), // Add border here
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shadowColor: Colors.black,
                      elevation: 4.0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      minimumSize: Size(380, 50),
                    ),
                    onPressed: () {},
                    child: Text(
                      'select address from map',
                      style:
                        TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(98, 0, 238, 1),
                                    fontFamily: 'Inter'),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Container(
                height: 100,
                width: 500,
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 60),
                child: ElevatedButton(
                  child: Container(
                    child: Text(
                      "submit",
                      style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(255, 255, 255, 1),
                                    fontFamily: 'Inter'),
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
              SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
        resizeToAvoidBottomInset: false,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
