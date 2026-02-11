// import 'package:flutter/material.dart';
// import 'package:sizer/sizer.dart';
// import 'package:voice_message_package/voice_message_package.dart';


// ///
// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);
//   @override
//   Widget build(BuildContext context) => Sizer(
//     builder: (_, __, ___) => MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         backgroundColor: Colors.grey.shade200,
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               VoiceMessageView(
//                 controller: VoiceController(
//                   audioSrc:
//                   'https://api.beemxyz.com/uploads/audio/07703f9e0d91a176cd84a506d627f4d7-1709794534650.m4a',
//                   maxDuration: const Duration(seconds: 10),
//                   isFile: false,
//                   onComplete: () {
//                     /// do something on complete
//                   },
//                   onPause: () {
//                     /// do something on pause
//                   },
//                   onPlaying: () {
//                     /// do something on playing
//                   },
//                   onError: (err) {
//                     /// do somethin on error
//                   },
//                 ),
//                 innerPadding: 12,
//                 cornerRadius: 20,
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }