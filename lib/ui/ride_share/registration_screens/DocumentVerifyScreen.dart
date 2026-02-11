import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DocumentVerifyScreen extends StatefulWidget {
  const DocumentVerifyScreen({super.key});

  @override
  State<DocumentVerifyScreen> createState() => _DocumentVerifyScreenState();
}

class _DocumentVerifyScreenState extends State<DocumentVerifyScreen> {
  @override
  Widget build(BuildContext context) {
     var mq = MediaQuery.of(context).size;
    return Scaffold(
body:  Column(

  children: [
    SizedBox(height: mq.height*0.2),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  Container(
height: mq.height*0.4,
width: mq.width*0.8,
// color: Colors.amber,
child: Image.asset('assets/docverify.png',fit: BoxFit.cover,),
  )
],),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  Text('documents submitted successfully',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,
  fontFamily: 'Inter',
  color: Color.fromRGBO(98, 0, 238, 1)),)
],),
SizedBox(height: 10,),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  Container(height: 50,width: mq.width*0.7,
  // color: Colors.amber,
    child: Text('we will review and advise within three days',
    textAlign: TextAlign. center,
    style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,fontFamily: 'Inter',
    color: Color.fromRGBO(100, 100, 100, 1)),),
  )
],),
SizedBox(height: 50,),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
Container(height: 50,
width: 230,
alignment: Alignment.center,
decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
color: Color.fromRGBO(98, 0, 238, 1),),
child: Text('continue',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,
color: Colors.white,fontFamily: 'Inter'),),


)

],),
SizedBox(height: 50,),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
Container(height: 50,
width: 230,
alignment: Alignment.center,
decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
color: Color.fromRGBO(98, 0, 238, 1),),
child: Text(' home',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,
color: Colors.white,fontFamily: 'Inter'),),


)

],),






],),



    );
  }
}