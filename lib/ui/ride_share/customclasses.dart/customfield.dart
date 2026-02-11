import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import 'customdropdown.dart';

class CustomField extends StatefulWidget {
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String>? onChanged;
  final String? dropdowntext;
  final double? width;
  final double? height;
  final String? title;
  final String? subtitle;
  final ImageProvider? leading;

  const CustomField({
    Key? key,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.dropdowntext,
    this.height,
    this.width,
    this.title,
    this.subtitle,
    this.leading,
  }) : super(key: key);

  @override
  State<CustomField> createState() => _CustomFieldState();
}

class _CustomFieldState extends State<CustomField> {
  bool _isDropdownOpen = false;
  bool istapped = false;
  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    return Row(
      children: [
        Container(
          height: 80,
          width: mq.width,
          // color: Colors.amber,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  // color: Colors.red,
                  borderRadius: BorderRadius.circular(50),
                       image: DecorationImage(
                              image: widget.leading!)
                ),
             
              ),
              Container(
                height: 60,
                width: mq.width * 0.85,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.title ?? '',
                          style: TextStyle(
                            color: Color.fromRGBO(0, 0, 0, 1),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Container(
                          width: widget.width,
                          height: widget.height,
                          // color: Colors.amber,
                          child: Stack(
                            children: [
                              DropdownButtonFormField2<String>(
                                onMenuStateChange: (isOpen) {
                                  debugPrint(
                                      'isOpen---------------->>>>$isOpen');
                                  setState(() {
                                    istapped = isOpen;
                                  });
                                },
                                isExpanded: !_isDropdownOpen,
                                decoration: InputDecoration(
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 0),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                    borderSide: BorderSide(
                                        color:
                                            Color.fromRGBO(147, 147, 147, 1)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                    borderSide: BorderSide(
                                        color:
                                            Color.fromRGBO(147, 147, 147, 1)),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                    borderSide: BorderSide(
                                        color:
                                            Color.fromRGBO(147, 147, 147, 1)),
                                  ),
                                ),
                                hint: Text(
                                  // _selectedValue,
                                  widget.dropdowntext ?? '',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Color.fromRGBO(0, 0, 0, 1),
                                    fontFamily: 'Inter',
                                  ),
                                ),
                                items: widget.items
                                    .map((item) => DropdownMenuItem<String>(
                                          value: item,
                                          child: Text(
                                            item,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              color: Color.fromRGBO(0, 0, 0, 1),
                                              fontFamily: 'Inter',
                                            ),
                                          ),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    // _selectedValue = value!;
                                    _isDropdownOpen = false;
                                  });
                                  widget.onChanged?.call(value!);
                                },
                                onSaved: (value) {
                                  // _selectedValue = value!;
                                },
                              ),
                              Positioned(
                                right: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _isDropdownOpen = !_isDropdownOpen;
                                    });
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        bottomRight: Radius.circular(5),
                                        topRight: Radius.circular(5),
                                      ),
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Color.fromRGBO(
                                                147, 147, 147, 1)),
                                        right: BorderSide(
                                            color: Color.fromRGBO(
                                                147, 147, 147, 1)),
                                        top: BorderSide(
                                            color: Color.fromRGBO(
                                                147, 147, 147, 1)),
                                      ),
                                      color: Color.fromRGBO(224, 203, 255, 1),
                                    ),
                                    child: Center(
                                      child: istapped
                                          ? Icon(
                                              Icons.keyboard_arrow_up_rounded,
                                              color: Colors.white,
                                            )
                                          : Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color: Colors.white,
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          widget.subtitle ?? '',
                          style: TextStyle(
                            color: Color.fromRGBO(147, 147, 147, 1),
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
