import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../customclasses.dart/customdropdown.dart';

class IdCardverificationScreen extends StatefulWidget {
  const IdCardverificationScreen({super.key});

  @override
  State<IdCardverificationScreen> createState() =>
      _IdCardverificationScreenState();
}

class _IdCardverificationScreenState extends State<IdCardverificationScreen> {
  List<String> countrylist = [
    "united kingdom",
    "australia",
    "canada",
  ];
  String selectedValue = 'canada';

  TextEditingController _dateController = TextEditingController();
  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = "${picked.toLocal()}".split(' ')[0];
      });
    }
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
          'operators license',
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
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 60,
                      width: mq.width * 0.9,
                      // color: Colors.indigo,
                    ),
                    Positioned(
                      bottom: 0,
                      child: Container(
                        height: 50,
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
                            // isDense: true,
                            // contentPadding: EdgeInsets.fromLTRB(20, 10, 5, 10),
                            hintText: 'enter license number',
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
                        width: 150,
                        alignment: Alignment.center,
                        color: Colors.white,
                        child: Row(
                          children: [
                            Icon(
                              Icons.emergency,
                              color: Colors.red,
                              size: 15,
                            ),
                            Text(
                              'license number',
                              style: TextStyle(
                                  fontSize: 14,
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
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 60,
                      width: mq.width * 0.9,
                      // color: Colors.indigo,
                    ),
                    Positioned(
                      bottom: 0,
                      child: Container(
                        height: 50,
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
                            // isDense: true,
                            // contentPadding: EdgeInsets.fromLTRB(20, 10, 5, 10),
                            hintText: 'enter license code',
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
                        width: 130,
                        alignment: Alignment.center,
                        color: Colors.white,
                        child: Row(
                          children: [
                            Icon(
                              Icons.emergency,
                              color: Colors.red,
                              size: 15,
                            ),
                            Text(
                              'license code',
                              style: TextStyle(
                                  fontSize: 14,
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
              height: 50,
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
                      left: 30,
                      child: Container(
                        height: mq.height * 0.022,
                        width: mq.width * 0.32,
                        color: Colors.white,
                        child: Row(
                          children: [
                            Icon(
                              Icons.emergency,
                              color: Colors.red,
                              size: 15,
                            ),
                            Text(
                              'driving license',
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
                        // color: Colors.indigo,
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
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(121, 121, 121, 1)),
                              ),
                            ),
                          


                            CustomDropdown(items: countrylist,dropheight: 30,
                            width:  mq.width * 0.46,text: selectedValue,height: 30,)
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
                        // color: Colors.red,
                        child: Row(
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
                                  // color: Colors.teal,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 40, width: 40,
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
                                      //  width: 160,
                                      // color: Colors.red,
                                      child: Column(
                                        children: [
                                          SizedBox(height: 10),
                                          Text(
                                            'upload license',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                              color: Color.fromRGBO(
                                                  0, 163, 255, 1),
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
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 60,
                      width: mq.width * 0.9,
                      // color: Colors.indigo,
                    ),
                    Positioned(
                      bottom: 0,
                      child: Container(
                        height: 50,
                        width: mq.width * 0.9,
                        // color: Colors.amber,
                        child: TextFormField(
                          controller: _dateController,

                          keyboardType: TextInputType.datetime,
                          cursorHeight: 25,
                          cursorColor: Color.fromRGBO(185, 185, 185, 1),
                          onTap: () => _selectDate(
                              context), // Open calendar picker on tap
                          readOnly: true,
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              icon: Icon(
                                size: 25,
                                Icons.event_outlined,
                                color: Colors.grey,
                              ),
                              onPressed: () => _selectDate(context),
                            ),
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
                            // isDense: true,
                            // contentPadding: EdgeInsets.fromLTRB(20, 10, 5, 10),
                            hintText: 'enter license expiry date',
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
                        width: 160,
                        alignment: Alignment.center,
                        color: Colors.white,
                        child: Row(
                          children: [
                            // Icon(
                            //   Icons.emergency,
                            //   color: Colors.red,
                            //   size: 15,
                            // ),
                            Text(
                              'license expiry date',
                              style: TextStyle(
                                  fontSize: 14,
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
              height: mq.height * 0.2,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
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
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
