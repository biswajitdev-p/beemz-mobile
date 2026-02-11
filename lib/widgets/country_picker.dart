import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class CountryPicker extends StatelessWidget {
  final Country country;
  final ValueSetter<Country> onCountrySelected;
  final VoidCallback? onTap;
  final Color? color;

  const CountryPicker({
    Key? key,
    required this.country,
    required this.onCountrySelected,
    this.color,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.all(4),
      margin: const EdgeInsets.fromLTRB(1, 1, 8, 1),
      decoration: BoxDecoration(
        color: color ?? context.colorScheme.secondary,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          bottomLeft: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: onTap ?? () async {
              var country = await showCountryPickerDialog(context);
              country?.let(onCountrySelected);
            },
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 8, top: 8, bottom: 8, end: 8),
                  child: Text(
                    "+${country.phoneCode}",
                    style: context.textTheme.labelLarge,
                  ),
                ),
                SizedBox(
                  height: 6,
                  child: AppImage.asset(
                    AppImages.iconsDownArrow,
                    color: context.colorScheme.onSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
