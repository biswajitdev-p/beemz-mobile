import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class CommonSliverAppBar extends StatelessWidget {
  const CommonSliverAppBar({
    Key? key,
    required this.title,
    this.isShowActions = true,
    this.isShowLeading = true,
    this.actions,
    this.onPressed

  }) : super(key: key);

  final String title;
  final bool isShowActions;
  final bool isShowLeading;
  final List<Widget>? actions;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      titleSpacing: isShowLeading ? null : 8,
      title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: context.textTheme.displayLarge,
          )),
      leading: isShowLeading ? IconButton(
        onPressed: () =>onPressed ?? Navigator.of(context).pop(),
        icon: Icon(
          Icons.arrow_back_ios_rounded,
          color: context.colorScheme.primary, size: 16,
        ),
      ) : null,
      actions: actions ?? (isShowActions ? [
        IconButton(onPressed: () {}, icon: AppImage.asset(AppImages.heart,  color: context.colorScheme.primary,)),
        IconButton(onPressed: () {}, icon: AppImage.asset(AppImages.share, color: context.colorScheme.primary,)),
      ] : null),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(),
      ),
    );
  }
}
