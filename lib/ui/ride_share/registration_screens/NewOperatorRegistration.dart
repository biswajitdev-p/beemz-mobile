import 'package:beemz/ui/ride_share/registration_screens/DrivingverificationScreen.dart';
import 'package:beemz/ui/ride_share/registration_screens/HomeAddress.dart';
import 'package:beemz/ui/ride_share/registration_screens/IdCardverificationScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../customclasses.dart/customrow.dart';
import 'IdVerification.dart';
import 'ReferenceScreen.dart';
import 'SelfieVerfication.dart';

class NewOperatorRegistration extends StatefulWidget {
  const NewOperatorRegistration({super.key});

  @override
  State<NewOperatorRegistration> createState() =>
      _NewOperatorRegistrationState();
}

class _NewOperatorRegistrationState extends State<NewOperatorRegistration> {
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'operator registration',
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color.fromRGBO(255, 255, 255, 1)),
        ),

        backgroundColor: Color.fromRGBO(98, 0, 238, 1),
        iconTheme: IconThemeData(color: Colors.white), // Set back button color
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          bottom: true,
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 80,
                    width: mq.width * 0.9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color.fromRGBO(244, 237, 255, 1)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.4,
                              // color: Colors.amber,
                              child: Text(
                                'your trust level',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(98, 0, 238, 1)),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.3,
                              // color: Colors.amber,
                              child: Text(
                                'not verified',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(255, 107, 0, 1)),
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                              height: 30,
                              width: mq.width * 0.4,
                              // color: Colors.amber,
                              child: RatingBar.builder(
                                initialRating: 1,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemSize: 20,
                                // Adjust the size of the stars
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 2.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20, // Adjust the size of the stars
                                ),
                                onRatingUpdate: (rating) {
                                  print(rating);
                                  // Handle rating update
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    // height: mq.height * 0.25,
                    width: mq.width * 0.9,
                    // color: Colors.green,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(25, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.3,
                              // color: Colors.amber,
                              child: Text(
                                'trust definition',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(0, 0, 0, 1)),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.4,
                              // color: Colors.amber,
                              child: RatingBar.builder(
                                initialRating: 0,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemSize: 20,
                                // Adjust the size of the stars
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 2.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20, // Adjust the size of the stars
                                ),
                                onRatingUpdate: (rating) {
                                  print(rating);
                                  // Handle rating update
                                },
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                              height: 30,
                              width: mq.width * 0.3,
                              // color: Colors.amber,
                              child: Text(
                                'not trusted',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(0, 0, 0, 1)),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.4,
                              // color: Colors.amber,
                              child: RatingBar.builder(
                                initialRating: 1,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemSize: 20,
                                // Adjust the size of the stars
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 2.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20, // Adjust the size of the stars
                                ),
                                onRatingUpdate: (rating) {
                                  print(rating);
                                  // Handle rating update
                                },
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                              height: 30,
                              width: mq.width * 0.3,
                              // color: Colors.amber,
                              child: Text(
                                'not verified',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(0, 0, 0, 1)),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.4,
                              // color: Colors.amber,
                              child: RatingBar.builder(
                                initialRating: 2,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemSize: 20,
                                // Adjust the size of the stars
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 2.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20, // Adjust the size of the stars
                                ),
                                onRatingUpdate: (rating) {
                                  print(rating);
                                  // Handle rating update
                                },
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                              height: 30,
                              width: mq.width * 0.3,
                              // color: Colors.amber,
                              child: Text(
                                'almost trusted',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(0, 0, 0, 1)),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.4,
                              // color: Colors.amber,
                              child: RatingBar.builder(
                                initialRating: 3,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemSize: 20,
                                // Adjust the size of the stars
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 2.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20, // Adjust the size of the stars
                                ),
                                onRatingUpdate: (rating) {
                                  print(rating);
                                  // Handle rating update
                                },
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                              height: 30,
                              width: mq.width * 0.3,
                              // color: Colors.amber,
                              child: Text(
                                'average trust',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(0, 0, 0, 1)),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.4,
                              // color: Colors.amber,
                              child: RatingBar.builder(
                                initialRating: 4,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemSize: 20,
                                // Adjust the size of the stars
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 2.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20, // Adjust the size of the stars
                                ),
                                onRatingUpdate: (rating) {
                                  print(rating);
                                  // Handle rating update
                                },
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                              height: 30,
                              width: mq.width * 0.3,
                              // color: Colors.amber,
                              child: Text(
                                'above average trust',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(0, 0, 0, 1)),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(20, 0, 0, 0),
                              height: 30,
                              width: mq.width * 0.4,
                              // color: Colors.amber,
                              child: RatingBar.builder(
                                initialRating: 5,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemSize: 20,
                                // Adjust the size of the stars
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 2.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20, // Adjust the size of the stars
                                ),
                                onRatingUpdate: (rating) {
                                  print(rating);
                                  // Handle rating update
                                },
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                              height: 30,
                              width: mq.width * 0.3,
                              // color: Colors.amber,
                              child: Text(
                                'super trust',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(0, 0, 0, 1)),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              CustomRow(
                leading: AssetImage('assets/trust.png'),
                title: 'id verification',
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => IdVerification(),
                      ));
                },
                fontsize: 12,
                color: Color.fromRGBO(255, 0, 214, 1),
                trailing: Icon(
                  Icons.new_releases_rounded,
                  color: Color.fromRGBO(171, 171, 171, 1),
                ),
              ),

              CustomRow(
                leading: AssetImage('assets/selfieverification.png'),
                title: 'selfie verification',
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SelfieVerfication(),
                      ));
                },
                fontsize: 12,
                color: Color.fromRGBO(255, 77, 0, 1),
                trailing: Icon(
                  Icons.new_releases_rounded,
                  color: Color.fromRGBO(171, 171, 171, 1),
                ),
              ),
              CustomRow(
                leading: AssetImage('assets/homeaddress.png'),
                title: 'home address',
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeAddress(),
                      ));
                },
                fontsize: 12,
                color: Color.fromRGBO(0, 56, 255, 1),
                trailing: Icon(
                  Icons.new_releases_rounded,
                  color: Color.fromRGBO(171, 171, 171, 1),
                ),
              ),
              CustomRow(
                leading: AssetImage('assets/reference.png'),
                title: 'references',
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReferenceScreen(),
                      ));
                },
                fontsize: 12,
                color: Color.fromRGBO(255, 121, 169, 1),
                trailing: Icon(
                  Icons.new_releases_rounded,
                  color: Color.fromRGBO(171, 171, 171, 1),
                ),
              ),
              CustomRow(
                leading: AssetImage('assets/operator license.png'),
                title: 'operator license',
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => IdCardverificationScreen(),
                      ));
                },
                fontsize: 12,
                color: Color.fromRGBO(0, 187, 7, 1),
                trailing: Icon(
                  Icons.new_releases_rounded,
                  color: Color.fromRGBO(171, 171, 171, 1),
                ),
              ),
              CustomRow(
                leading: AssetImage('assets/permit.png'),
                title: 'professional permits',
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DrivingVerificationScreen(),
                      ));
                },
                fontsize: 12,
                color: Color.fromRGBO(105, 0, 187, 1),
                trailing: Icon(
                  Icons.new_releases_rounded,
                  color: Color.fromRGBO(171, 171, 171, 1),
                ),
              ),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 15,
                  ),
                  Text(
                    'note:please keep beɘmz open or in the background always',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color.fromRGBO(0, 0, 0, 1)),
                  ),
                ],
              ),
              // SizedBox(
              //   height: 20,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
