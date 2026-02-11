import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';

class CustomCheckBoxListTile extends StatelessWidget {
  final String label;
  final void Function(bool?)? onChanged;
  final bool value;

  const CustomCheckBoxListTile(
      {super.key,
        required this.label,
        required this.onChanged,
        required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.textTheme.titleMedium
              ?.copyWith(color: context.colorScheme.tertiary),
        ),
        SizedBox(
          height: 24.0,
          width: 24.0,
          child: Checkbox(
            side: BorderSide(
                                    color: context.theme.primaryColorDark,// Set the border color to purple
                                  ),
            fillColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return context.theme.primaryColorDark;
                            }
                            return context.colorScheme.surface;
                          }),
            value: value,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}