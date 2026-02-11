import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class CustomDropdown extends StatefulWidget {
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String>? onChanged;
  final double? width;
  final double? height;
  final String? text;
  final double? dropheight;

  const CustomDropdown({
    Key? key,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.width,
    this.height,
    this.text,
    this.dropheight,
  }) : super(key: key);

  @override
  _CustomDropdownState createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  bool _isDropdownOpen = false;
  // late String _selectedValue;
  bool istapped = false;
  @override
  void initState() {
    super.initState();
    // _selectedValue = widget.selectedValue ?? widget.items.first;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      // color: Colors.amber,
      child: Stack(
        children: [
          DropdownButtonFormField2<String>(
            onMenuStateChange: (isOpen) {
              debugPrint('isOpen---------------->>>>$isOpen');
              setState(() {
                istapped = isOpen;
              });
            },
            isExpanded: !_isDropdownOpen,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Color.fromRGBO(147, 147, 147, 1)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Color.fromRGBO(147, 147, 147, 1)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Color.fromRGBO(147, 147, 147, 1)),
              ),
            ),
            hint: Text(
              widget.text ?? '',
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
                height: widget.dropheight,
                width: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                  border: Border(
                    bottom: BorderSide(color: Color.fromRGBO(147, 147, 147, 1)),
                    right: BorderSide(color: Color.fromRGBO(147, 147, 147, 1)),
                    top: BorderSide(color: Color.fromRGBO(147, 147, 147, 1)),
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
    );
  }
}
