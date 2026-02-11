import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  CommonAppBar({
    Key? key,
    required this.title,
    this.actions = const [],
    this.isShowLeading = true,
    this.onBackTap,
    this.backgroundColor
  }) : super(key: key);

  final Widget title;
  final List<Widget>? actions;
  final bool isShowLeading;
  final VoidCallback? onBackTap;
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title,
      leading: isShowLeading ? BackIcon(onPressed: onBackTap) : null,
      actions: actions,
      titleSpacing: isShowLeading ? null : 16,
      centerTitle: false,
      backgroundColor: backgroundColor ?? context.colorScheme.primary,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class BackIcon extends StatelessWidget {
  final VoidCallback? onPressed;

  const BackIcon({Key? key, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ?? ()=>
      
      Navigator.of(context).maybePop(true),
      // Navigator.of(context).maybePop(true),
      splashRadius: 24,
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      icon: AppImage.asset(AppImages.backArrow,color: context.colorScheme.background,),
    );
  }
}

class ActionIcon extends IconButton {
  const ActionIcon({
    Key? key,
    required VoidCallback onPressed,
    required Widget icon,
    VisualDensity? visualDensity,
    String? tooltip,
  }) : super(
          key: key,
          icon: icon,
          onPressed: onPressed,
          visualDensity: visualDensity ?? VisualDensity.compact,
          tooltip: tooltip,
          splashRadius: 24,
        );
}
