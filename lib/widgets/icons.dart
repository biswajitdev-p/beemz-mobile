import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class BackIcon extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? color;

  const BackIcon({Key? key, this.onPressed, this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ?? Navigator.of(context).maybePop,
      splashRadius: 24,
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      icon:AppImage.asset(AppImages.backArrow,color: color ?? context.colorScheme.background,),
    );
  }
}
