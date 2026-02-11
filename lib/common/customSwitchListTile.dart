import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class CustomSwitchListTile extends StatelessWidget {
  final String label;
  final void Function(bool) onChanged;
  final bool value;

  const CustomSwitchListTile(
      {super.key,
        required this.label,
        required this.onChanged,
        required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            overflow: TextOverflow.clip,
            style: context.textTheme.headlineLarge?.copyWith(
              fontSize: 16, /*color: context.colorScheme.background*/
            ),
          ),
        ),
        CustomSwitch(
          onChanged: onChanged,
          value: value,
          disabledThumbColor: context.colorScheme.primary,
          disabledTrackColor: AppColor.lightCard,
        ),
      ],
    );
  }
}
