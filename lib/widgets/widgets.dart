import 'dart:async';
import 'dart:math' as math;

import 'package:beemz/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

export 'app_dialog.dart';
export 'common_bottom_sheet.dart';
export 'icons.dart';
export 'loader.dart';
export 'permission_dialog.dart';
export 'tab_bar.dart';

part 'src/drop_down.dart';

class AppDialogButton {
  final String label;
  final VoidCallback? onPressed;

  const AppDialogButton({
    required this.label,
    required this.onPressed,
  });
}

class CommonBottomSheetButton {
  final String label;
  final VoidCallback? onPressed;
  final Color? primary;

  const CommonBottomSheetButton({
    required this.label,
    required this.onPressed,
    this.primary,
  });
}

class BottomNavigationButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final Color? primary;
  final double? elevation;
  final Color? backgroundColor;

  const BottomNavigationButton({
    Key? key,
    required this.onPressed,
    required this.label,
    this.primary,
    this.elevation,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: elevation ?? 16,
      color: backgroundColor ?? AppColor.transparent,
      child: IntrinsicHeight(
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.fromLTRB(
              16, 8, 16, 8 + context.mediaQueryInsets.bottom),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: primary ?? context.theme.colorScheme.primary),
            onPressed: onPressed,
            child: Text(label),
          ),
        ),
      ),
    );
  }
}

class CommonAuthView extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const CommonAuthView({required this.child, Key? key, this.padding})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      height: double.maxFinite,
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: context.colorScheme.background,
        image: const DecorationImage(
          image: AssetImage(AppImages.bottomBg),
          alignment: Alignment.bottomRight,
        ),
      ),
      child: child,
    );
  }
}
