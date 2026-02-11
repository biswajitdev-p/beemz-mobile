import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../customclasses.dart/customdropdown.dart';
import 'DocumentVerifyScreen.dart';

class DrivingVerificationScreen extends StatefulWidget {
  const DrivingVerificationScreen({super.key});

  @override
  State<DrivingVerificationScreen> createState() =>
      _DrivingVerificationScreenState();
}

class _DrivingVerificationScreenState extends State<DrivingVerificationScreen> {
  List<String> countrylist1 = [
    "united kingdom",
    "australia",
    "canada",
  ];
  String selectedValue1 = 'canada';

  List<String> countrylist2 = [
    "united kingdom",
    "australia",
    "canada",
  ];
  String selectedValue2 = 'australia';

  List<String> countrylist3 = [
    "united kingdom",
    "australia",
    "canada",
  ];
  String selectedValue3 = 'united kingdom';

  dialogbox() {
    var mq = MediaQuery.of(context).size;
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                // height: mq.height*0.25,
                width: 300,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white),
                child: Column(
                  children: [
                    SizedBox(
                      height: 30,
                    ),
                    Container(
                      // height: mq.height*0.07,
                      width: 260,
                      // color: Colors.amber,
                      child: Text(
                        'allow access to your media/files/camera for the document upload.',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Inter'),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 40,
                      width: 280,
                      // color: Colors.red,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            onTap: () {
                              buildbottomsheet();
                            },
                            child: Text(
                              'allow access',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                  fontFamily: 'Inter',
                                  color: Color.fromRGBO(98, 0, 238, 1)),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'deny',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                  fontFamily: 'Inter',
                                  color: Color.fromRGBO(98, 0, 238, 1)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  buildbottomsheet() {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        var mq = MediaQuery.of(context).size;
        return Container(
          height: 300,
          width: mq.width * 1,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              color: Colors.white),
          child: Column(
            children: [
              SizedBox(
                height: 5,
              ),
              Container(
                height: 10,
                width: 40,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Color.fromRGBO(98, 0, 238, 1)),
              ),
              SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 40,
                  ),
                  Text(
                    'take/upload image',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                        color: Color.fromRGBO(0, 0, 0, 1)),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 200,
                    width: 100,
                    // color: Colors.amber,
                    child: Column(
                      children: [
                        Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadiusDirectional.circular(50),
                                border: Border.all(
                                    color: Color.fromRGBO(131, 131, 131, 1)),
                                color: Colors.white),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 30,
                                  width: 30,
                                  child: Image.asset('assets/camera.png'),
                                ),
                              ],
                            )),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          'camera',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              color: Colors.black),
                        )
                      ],
                    ),
                  ),
                  Container(
                    height: 200,
                    width: 100,
                    // color: Colors.amber,
                    child: Column(
                      children: [
                        Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadiusDirectional.circular(50),
                                border: Border.all(
                                    color: Color.fromRGBO(131, 131, 131, 1)),
                                color: Colors.white),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 30,
                                  width: 30,
                                  child: Image.asset('assets/gallery.png'),
                                ),
                              ],
                            )),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          'gallery',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              color: Colors.black),
                        )
                      ],
                    ),
                  ),
                  Container(
                    height: 200,
                    width: 100,
                    // color: Colors.amber,
                    child: Column(
                      children: [
                        Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadiusDirectional.circular(50),
                                border: Border.all(
                                    color: Color.fromRGBO(131, 131, 131, 1)),
                                color: Colors.white),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 30,
                                  width: 30,
                                  child: Image.asset('assets/document.png'),
                                ),
                              ],
                            )),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          'files',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              color: Colors.black),
                        )
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  buildadddocument() {
    var mq = MediaQuery.of(context).size;
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              // height: 200,
              width: 300,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10), color: Colors.white),
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 20, width: 20,
                          // color:  Colors.amber,
                          margin: EdgeInsets.fromLTRB(0, 5, 15, 0),
                          child: Icon(
                            Icons.close,
                            size: 25,
                            color: Colors.black,
                          ),
                        ),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'input name of document',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color.fromRGBO(98, 0, 238, 1),
                            fontFamily: 'Inter'),
                      )
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 60,
                        width: mq.width * 0.50,
                        // color: Colors.amber,
                        child: TextFormField(
                          decoration: InputDecoration(
                              hintText: 'enter document name',
                              hintStyle: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromRGBO(177, 177, 177, 1)),
                              border: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color:
                                          Color.fromRGBO(167, 167, 167, 1))
                                          )),
                        ),
                      )
                    ],
                  ),
                  Container(
                    height: 90,
                    width: mq.width * 0.6,
                    // color: Colors.red,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            dialogbox();
                          },
                          child: DottedBorder(
                            radius: Radius.circular(10),
                            borderType: BorderType.RRect,
                            dashPattern: [4, 6],
                            color: Color.fromRGBO(185, 185, 185, 1),
                            child: Container(
                              height: 60,
                              width: mq.width * .55,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                // color: Colors.amber,
                                // border: Border.all(
                                //     color: Color.fromRGBO(185, 185, 185, 1))
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 40,
                                    width: 30,
                                    // color: Colors.red,
                                    child: Icon(
                                      Icons.file_upload_outlined,
                                      color: Color.fromRGBO(173, 173, 173, 1),
                                    ),
                                  ),
                                  // SizedBox(
                                  //   width: 30,
                                  // ),
                                  Container(
                                    height: 60,
                                    // width: 160,
                                    // color: Colors.red,
                                    child: Column(
                                      children: [
                                        SizedBox(height: 5),
                                        Text(
                                          'upload document',
                                          style: TextStyle(
                                            fontSize: 14, fontFamily: 'Inter',
                                            fontWeight: FontWeight.w300,
                                            color:
                                                Color.fromRGBO(0, 163, 255, 1),
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: Color.fromRGBO(
                                                0,
                                                163,
                                                255,
                                                1), // Customize underline color
                                            decorationThickness:
                                                2.0, // Customize underline thickness
                                            decorationStyle: TextDecorationStyle
                                                .solid, // Customize underline style
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          'upload side having picture',
                                          style: TextStyle(
                                              fontSize: 10,
                                              fontFamily: 'Inter',
                                              fontWeight: FontWeight.w400,
                                              color: Color.fromRGBO(
                                                  98, 99, 99, 1)),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),     SizedBox(height: 30),
                ],
              ),
            )
          ]));
        });
  }

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(98, 0, 238, 1),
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
          'professional permits',
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color.fromRGBO(255, 255, 255, 1),
              fontFamily: 'Inter'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                SizedBox(
                  width: 20,
                ),
                Text(
                  'optional vehicle details',
                  style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(121, 121, 121, 1)),
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      height: mq.height * 0.24,
                      width: mq.width * 0.9,
                      // color: Colors.amber,
                    ),
                    Positioned(
                      bottom: 0,
                      child: Container(
                        height: mq.height * 0.23,
                        width: mq.width * 0.9,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            // color: Colors.red,
                            border: Border.all(
                                color: Color.fromRGBO(185, 185, 185, 1))),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 30,
                      child: Container(
                        height: mq.height * 0.022,
                        width: mq.width * 0.5,
                        color: Colors.white,
                        child: Row(
                          children: [
                            // Icon(
                            //   Icons.emergency,
                            //   color: Colors.red,
                            //   size: 15,
                            // ),
                            Text(
                              'professional driving permit',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromRGBO(98, 0, 238, 1),
                                  fontFamily: 'Inter'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 30,
                      child: Container(
                        // height: 60,
                        width: mq.width * 0.9,
                        // color: Colors.amber,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              height: 50,
                              // width: 150,
                              // color: Colors.red,
                              child: Text(
                                'country of issue',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(121, 121, 121, 1)),
                              ),
                            ),
                           
                              CustomDropdown(items: countrylist1,dropheight: 30,
                            width:  mq.width * 0.46,text: selectedValue1,height: 30,)
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 100,
                    ),
                    Positioned(
                      bottom: 10,
                      child: Container(
                        // height: 90,
                        width: mq.width * 0.9,
                        // color: Colors.pink,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                dialogbox();
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  DottedBorder(
                                    radius: Radius.circular(10),
                                    borderType: BorderType.RRect,
                                    dashPattern: [4, 6],
                                    color: Color.fromRGBO(185, 185, 185, 1),
                                    child: Container(
                                      // height: 70,
                                      width: mq.width * .8,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 40, width: 40,
                                            // color: Colors.red,
                                            child: Icon(
                                              Icons.file_upload_outlined,
                                              color: Color.fromRGBO(
                                                  173, 173, 173, 1),
                                            ),
                                          ),
                                          // SizedBox(
                                          //   width: 30,
                                          // ),
                                          Container(
                                            height: 60,
                                            //  width: 160,
                                            // color: Colors.red,
                                            child: Column(
                                              children: [
                                                SizedBox(height: 10),
                                                Text(
                                                  'upload driving permit',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: 'Inter',
                                                    fontWeight: FontWeight.w300,
                                                    color: Color.fromRGBO(
                                                        0, 163, 255, 1),
                                                    decoration: TextDecoration
                                                        .underline,
                                                    decorationColor: Color.fromRGBO(
                                                        0,
                                                        163,
                                                        255,
                                                        1), // Customize underline color
                                                    decorationThickness:
                                                        2.0, // Customize underline thickness
                                                    decorationStyle:
                                                        TextDecorationStyle
                                                            .solid, // Customize underline style
                                                  ),
                                                ),
                                                SizedBox(height: 5),
                                                Text(
                                                  'upload side with picture',
                                                  style: TextStyle(
                                                      fontSize: 10,
                                                      fontFamily: 'Inter',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Color.fromRGBO(
                                                          98, 99, 99, 1)),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      height: mq.height * 0.24,
                      width: mq.width * 0.9,
                      // color: Colors.amber,
                    ),
                    Positioned(
                      bottom: 0,
                      child: Container(
                        height: mq.height * 0.23,
                        width: mq.width * 0.9,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            // color: Colors.red,
                            border: Border.all(
                                color: Color.fromRGBO(185, 185, 185, 1))),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 30,
                      child: Container(
                        alignment: Alignment.center,
                        height: mq.height * 0.022,
                        width: mq.width * 0.5,
                        color: Colors.white,
                        child: Row(
                          children: [
                            // Icon(
                            //   Icons.emergency,
                            //   color: Colors.red,
                            //   size: 15,
                            // ),
                            Text(
                              'pilot license/authorization',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromRGBO(98, 0, 238, 1),
                                  fontFamily: 'Inter'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 30,
                      child: Container(
                        // height: 60,
                        width: mq.width * 0.9,
                        // color: Colors.amber,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              height: 50,
                              // width: 150,
                              // color: Colors.red,
                              child: Text(
                                'country of issue',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(121, 121, 121, 1)),
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                              CustomDropdown(items: countrylist2,dropheight: 30,
                            width:  mq.width * 0.46,text: selectedValue2,height: 30,)
                            
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 100,
                    ),
                    Positioned(
                      bottom: 10,
                      child: Container(
                        // height: 90,
                        width: mq.width * 0.9,
                        // color: Colors.pink,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                dialogbox();
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  DottedBorder(
                                    radius: Radius.circular(10),
                                    borderType: BorderType.RRect,
                                    dashPattern: [4, 6],
                                    color: Color.fromRGBO(185, 185, 185, 1),
                                    child: Container(
                                      // height: 70,
                                      width: mq.width * .8,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        // color: Colors.amber,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 40, width: 40,
                                            // color: Colors.red,
                                            child: Icon(
                                              Icons.file_upload_outlined,
                                              color: Color.fromRGBO(
                                                  173, 173, 173, 1),
                                            ),
                                          ),
                                          // SizedBox(
                                          //   width: 30,
                                          // ),
                                          Container(
                                            height: 60,
                                            //  width: 160,
                                            // color: Colors.red,
                                            child: Column(
                                              children: [
                                                SizedBox(height: 10),
                                                Text(
                                                  'upload pilot license',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: 'Inter',
                                                    fontWeight: FontWeight.w300,
                                                    color: Color.fromRGBO(
                                                        0, 163, 255, 1),
                                                    decoration: TextDecoration
                                                        .underline,
                                                    decorationColor: Color.fromRGBO(
                                                        0,
                                                        163,
                                                        255,
                                                        1), // Customize underline color
                                                    decorationThickness:
                                                        2.0, // Customize underline thickness
                                                    decorationStyle:
                                                        TextDecorationStyle
                                                            .solid, // Customize underline style
                                                  ),
                                                ),
                                                SizedBox(height: 5),
                                                Text(
                                                  'upload side with picture',
                                                  style: TextStyle(
                                                      fontSize: 10,
                                                      fontFamily: 'Inter',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Color.fromRGBO(
                                                          98, 99, 99, 1)),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      height: mq.height * 0.24,
                      width: mq.width * 0.9,
                      // color: Colors.amber,
                    ),
                    Positioned(
                      bottom: 0,
                      child: Container(
                        height: mq.height * 0.23,
                        width: mq.width * 0.9,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            // color: Colors.red,
                            border: Border.all(
                                color: Color.fromRGBO(185, 185, 185, 1))),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 30,
                      child: Container(
                        alignment: Alignment.center,
                        height: mq.height * 0.022,
                        width: mq.width * 0.5,
                        color: Colors.white,
                        child: Row(
                          children: [
                            // Icon(
                            //   Icons.emergency,
                            //   color: Colors.red,
                            //   size: 15,
                            // ),
                            Text(
                              'boat license/ authorization',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromRGBO(98, 0, 238, 1),
                                  fontFamily: 'Inter'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 30,
                      child: Container(
                        // height: 60,
                        width: mq.width * 0.9,
                        // color: Colors.amber,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              height: 50,
                              // width: 150,
                              // color: Colors.red,
                              child: Text(
                                'country of issue',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(121, 121, 121, 1)),
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                              CustomDropdown(items: countrylist3,dropheight: 30,
                            width:  mq.width * 0.46,text: selectedValue3,height: 30,)
                          
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 100,
                    ),
                    Positioned(
                      bottom: 10,
                      child: Container(
                        // height: 90,
                        width: mq.width * 0.9,
                        // color: Colors.pink,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                dialogbox();
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  DottedBorder(
                                    radius: Radius.circular(10),
                                    borderType: BorderType.RRect,
                                    dashPattern: [4, 6],
                                    color: Color.fromRGBO(185, 185, 185, 1),
                                    child: Container(
                                      // height: 70,
                                      width: mq.width * .8,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        // color: Colors.amber,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 40, width: 40,
                                            // color: Colors.red,
                                            child: Icon(
                                              Icons.file_upload_outlined,
                                              color: Color.fromRGBO(
                                                  173, 173, 173, 1),
                                            ),
                                          ),
                                          // SizedBox(
                                          //   width: 30,
                                          // ),
                                          Container(
                                            height: 60,
                                            //  width: 160,
                                            // color: Colors.red,
                                            child: Column(
                                              children: [
                                                SizedBox(height: 10),
                                                Text(
                                                  'upload boat license',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: 'Inter',
                                                    fontWeight: FontWeight.w300,
                                                    color: Color.fromRGBO(
                                                        0, 163, 255, 1),
                                                    decoration: TextDecoration
                                                        .underline,
                                                    decorationColor: Color.fromRGBO(
                                                        0,
                                                        163,
                                                        255,
                                                        1), // Customize underline color
                                                    decorationThickness:
                                                        2.0, // Customize underline thickness
                                                    decorationStyle:
                                                        TextDecorationStyle
                                                            .solid, // Customize underline style
                                                  ),
                                                ),
                                                SizedBox(height: 5),
                                                Text(
                                                  'upload side with picture',
                                                  style: TextStyle(
                                                      fontSize: 10,
                                                      fontFamily: 'Inter',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Color.fromRGBO(
                                                          98, 99, 99, 1)),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 40,
            ),
            Row(
              children: [
                SizedBox(
                  width: 40,
                ),
                Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Color.fromRGBO(98, 0, 238, 1)),
                  child: Column(
                    children: [
                      Icon(
                        Icons.add,
                        color: Colors.white,
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                GestureDetector(
                  onTap: () {
                    buildadddocument();
                  },
                  child: Text(
                    'add other documents',
                    style: TextStyle(
                      fontSize: 16, fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(0, 163, 255, 1),
                      decoration: TextDecoration.underline,
                      decorationColor: Color.fromRGBO(
                          0, 163, 255, 1), // Customize underline color
                      decorationThickness: 2.0, // Customize underline thickness
                      decorationStyle: TextDecorationStyle
                          .solid, // Customize underline style
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: mq.height * 0.06,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => DocumentVerifyScreen()),
                    );
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 50,
                    width: 232,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color.fromRGBO(98, 0, 238, 1)),
                    child: Text(
                      'submit',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(255, 255, 255, 1)),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: mq.height * 0.05,
            )
          ],
        ),
      ),
    );
  }
}
