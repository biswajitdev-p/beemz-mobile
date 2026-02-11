import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class ReferenceScreen extends StatefulWidget {
  const ReferenceScreen({super.key});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  String? selectedValue = 'name';

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return MaterialApp(
      // Wrap your app with MaterialApp
      home: DefaultTabController(
        length: 4,
        child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              title: Text(
                'reference',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color.fromRGBO(255, 255, 255, 1),
                    fontFamily: 'Inter'),
              ),
              foregroundColor: Colors.white,
              backgroundColor: Color(0xFF6200EE),
              iconTheme: IconThemeData(color: Colors.white),
            ),
            body: Column(
              children: [
                SizedBox(
                  height: 0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 60,
                      width: mq.width * 0.97,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.grey[200],
                      ),
                      child: TabBar(
                        indicatorPadding: EdgeInsets.all(5),
                        // Add TabBar to the bottom property of AppBar
                        tabs: [
                          Tab(text: 'reference'),
                          Tab(text: 'linked'),
                          Tab(text: 'followers'),
                          Tab(text: 'contacts'),
                        ],
                        indicatorColor: Colors.transparent,
                        dividerColor: Colors.transparent,
                        labelColor: Color.fromRGBO(98, 0, 238, 1),
                        unselectedLabelColor: Colors.grey,
                        indicator: BoxDecoration(
                          color: Color.fromRGBO(255, 255, 255, 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                      ),
                    ),
                  ],
                ),
                Flexible(
                  child: TabBarView(
                    children: [
                      Column(
                        children: [
                          Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(15, 15, 15, 0),
                                child: Text(
                                  'select at least 3 reference for your trust level',
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.grey),
                                ),
                              )),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 15),
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.grey), // Add border color
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 15,
                                ),
                                Text(
                                  'search here',
                                  style: TextStyle(
                                      fontSize: 13, color: Colors.grey),
                                ),
                                Spacer(),
                                VerticalDivider(
                                  thickness: 1,
                                  color: Colors.grey,
                                ),
                                SizedBox(
                                  width: 30,
                                ),
                                DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: selectedValue,
                                    items: <String>['name', 'B', 'C', 'D']
                                        .map((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(
                                          value,
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        selectedValue = newValue;
                                      });
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: 30,
                                ),
                              ],
                            ),
                          )
                        ],
                      ),

                      // Content for 'linked' tab
                      Center(
                        child: Text('Linked Content'),
                      ),
                      // Content for 'followers' tab
                      Center(
                        child: Text('Followers Content'),
                      ),
                      // Content for 'contacts' tab
                      Center(
                        child: Text('Contacts Content'),
                      ),
                      
                    ],
                  ),
                ),
              ],
            )),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
