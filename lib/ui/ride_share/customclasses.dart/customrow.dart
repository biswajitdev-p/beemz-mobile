import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomRow extends StatefulWidget {
  final ImageProvider leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Color color;
  final Widget? divider;
  final ImageProvider? image;
  final Widget? type;
  final VoidCallback? onTap;
  final Color? iconcolor;
  final double? fontsize;

  const CustomRow({
    required this.leading,
    required this.title,
     this.subtitle,
     this.trailing, 
     required this.color,
     this.divider,
     this.image,
     this.type,
     this.onTap,
       this.fontsize,
    Key? key,
     this.iconcolor,
  }) : super(key: key);

  @override
  State<CustomRow> createState() => _CustomRowState();
}

class _CustomRowState extends State<CustomRow> {
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 60,
              width: mq.width * 0.9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Color.fromRGBO(243, 245, 249, 1),
              ),
              child: Row(
                children: [
                  SizedBox(width: 30),
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: widget.color),
                      child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
Container(height: 16,width: 16,decoration: BoxDecoration(
  image: DecorationImage(image: widget.leading)),)

                    ],),
                  ),
                  SizedBox(width: 20),
                  GestureDetector(onTap: widget.onTap,
                    
                    child: Container(
                      // height: 35,
                      width: mq.width * 0.5,
                    
                      // color: Colors.amber,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.title,
                                style: TextStyle(
                                  color: Color.fromRGBO(45, 55, 72, 1),
                                  fontSize: widget.fontsize,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 5),
                              if(widget.image !=null)
                              Container(height: 20,width:20,
                              // color: Colors.red,
                       decoration: BoxDecoration(image: DecorationImage(image: widget.image!)),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              if (widget.subtitle != null)
                              Text(
                                widget.subtitle!,
                                style: TextStyle(
                                  color: Color.fromRGBO(133, 133, 133, 1),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                      if (widget.trailing != null)
                  Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: widget.trailing!,
                  ),
                ],
              ),
            ),
          ],
        ),
        if(widget.divider !=null)
        Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [Container(width: mq.width*0.9,
child: Divider(thickness: 1,color: Colors.black,),
)],),
        SizedBox(
          height: 10,
        )
      ],
    );
  }
}
