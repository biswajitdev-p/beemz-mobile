import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_switch/flutter_switch.dart';

import 'NewOperatorRegistration.dart';
import 'Setting.dart';
import '../customclasses.dart/customrow.dart';
import 'appsetting.dart';

class RideSelection extends StatefulWidget {
  const RideSelection({super.key});
  @override
  State<RideSelection> createState() => _RideSelectionState();
}

bool status = true;
bool status1 = false;

class _RideSelectionState extends State<RideSelection> {
  @override
  Widget build(BuildContext context) {
    // var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: const Icon(
            Icons.arrow_back,
            color: Color.fromRGBO(255, 255, 255, 1),
          ),
        ),
        title: const Text(
          'menu',
          // 'ride share menu',
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color.fromRGBO(255, 255, 255, 1)),
        ),
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF6200EE),
        // Set app bar background color
        iconTheme:
            const IconThemeData(color: Colors.white), // Set back button color
      ), // AppBar
      body: Container(
        alignment: Alignment.center,
        child: const Text(
          'This feature is coming soon',
          // 'ride share menu',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      //* Coming soon feature
//       SingleChildScrollView(
//         child: SafeArea(
//           bottom: true,
//           child: Column(
//             children: [
//               SizedBox(
//                 height: 10,
//               ),
// CustomRow(leading:AssetImage('assets/passengerprofile.png'),
// title: 'passenger profile', color: Color.fromRGBO(255, 213, 64, 1), fontsize:14,
// trailing: GestureDetector(
//   onTap: () {
//     setState(() {
//       status =! status;
//       if(status =true){
//         status1 =false;
//       }
//     });
//   },
//   child:
//   status
//   ? Icon(Icons.radio_button_checked,color: Color.fromRGBO(98, 0, 238, 1),)
//   :Icon(Icons.radio_button_off,color: Color.fromRGBO(169, 169, 169, 1),)
//   ),),
// CustomRow(leading: AssetImage('assets/validate.png'),title: 'validate as an operator',fontsize:14,
// onTap: () {
//   Navigator.push(context, MaterialPageRoute(builder: (context) => NewOperatorRegistration(),));
// },
// trailing: GestureDetector(
//   onTap: () {
//     setState(() {
//       status1 =! status1;
//       if(status1 =true){
//         status=false;
//       }
//     });
//   },
//   child:
//   status1
//   ?Icon(Icons.radio_button_checked,color: Color.fromRGBO(98, 0, 238, 1))
//   :Icon(Icons.radio_button_off,color: Color.fromRGBO(169, 169, 169, 1),)
//   ),color: Color.fromRGBO(255, 115, 2, 1),
// divider: Divider(), ),
// SizedBox(height: 10,),
// CustomRow(leading: AssetImage('assets/trust.png'), title: 'trust settings',fontsize:14,
// color: Color.fromRGBO(241, 82, 255, 1),),
// CustomRow(leading: AssetImage('assets/guide.png'), title: 'how to guide',fontsize:14,
// color: Color.fromRGBO(79, 228, 76, 1)),
// CustomRow(leading: AssetImage('assets/passengerview.png'), title: 'passenger view',fontsize:14,
// color: Color.fromRGBO(0, 133, 255, 1)),
// CustomRow(leading: AssetImage('assets/passengerlog.png'), title: 'passenger log',fontsize:14,
// subtitle: 'rides /trips requested',color: Color.fromRGBO(241, 82, 255, 1)),
// CustomRow(leading: AssetImage('assets/contacts.png'), title: 'my contacts',fontsize:14,
// color: Color.fromRGBO(255, 115, 2, 1)),
// CustomRow(leading: AssetImage('assets/chats.png'), title: 'chats',fontsize:14,
// color: Color.fromRGBO(0, 207, 115, 1)),
// CustomRow(leading: AssetImage('assets/location.png'), title: 'location log',fontsize:14,
// color: Color.fromRGBO(255, 94, 75, 1)),
// CustomRow(leading: AssetImage('assets/track.png'), title: 'track and trace',fontsize:14,
// color: Color.fromRGBO(241, 82, 255, 1)),
// CustomRow(leading: AssetImage('assets/posts.png'), title: 'posts',fontsize:14,
// color: Color.fromRGBO(64, 78, 255, 1)),
// CustomRow(leading: AssetImage('assets/events.png'), title: 'events',fontsize:14,
// color: Color.fromRGBO(255, 112, 173, 1)),
// CustomRow(leading: AssetImage('assets/notifications.png'), title: 'notifications',fontsize:14,
// color: Color.fromRGBO(152, 82, 255, 1)),

// CustomRow(leading: AssetImage('assets/settings.png'), title: 'app setting',
// onTap: () {
//     Navigator.push(context, MaterialPageRoute(builder: (context) => AppSettingScreen(),));
// },
// color: Color.fromRGBO(255, 94, 75, 1)),

//             SizedBox(
//                 height: 10,
//               )
//             ],
//           ),
//         ),
//       ),
    );
  }
}
