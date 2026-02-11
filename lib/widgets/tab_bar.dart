import 'package:beemz/app/app.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class UnderlinedTabBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController? controller;
  final List<Widget> tabs;
  final void Function(int index)? onTap;

  const UnderlinedTabBar({
    Key? key,
    this.controller,
    required this.tabs,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox.fromSize(
      size: preferredSize,
      child: TabBar(
        controller: controller,
        tabs: tabs,
        onTap: onTap,
        isScrollable: true,
        labelColor: context.colorScheme.onPrimary,
        unselectedLabelColor: context.colorScheme.onPrimary.withOpacity(0.2),
        labelPadding: const EdgeInsets.symmetric(horizontal: 16),
        indicatorSize: TabBarIndicatorSize.label,
        indicator: _UnderlineTabIndicatorDecoration(context.colorScheme.secondary),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(36);
}

class _UnderlineTabIndicatorDecoration extends Decoration {
  final Color color;

  const _UnderlineTabIndicatorDecoration(this.color);

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) => _UnderlineTabIndicatorPainter(color, onChanged);
}

class _UnderlineTabIndicatorPainter extends BoxPainter {
  final Color color;
  final Paint _paint;

  _UnderlineTabIndicatorPainter(this.color, [VoidCallback? onChanged])
      : _paint = Paint()
          ..color = color
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
        super(onChanged);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    var startPoint = offset + Offset(0, (configuration.size?.height ?? 0) - 4);
    var endPoint = startPoint + const Offset(20, 0);
    canvas.drawLine(startPoint, endPoint, _paint);
  }
}

class RoundedTabBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController? controller;
  final List<Widget> tabs;
  final void Function(int index)? onTap;

  const RoundedTabBar({
    Key? key,
    this.controller,
    required this.tabs,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: preferredSize.height,
      child: Material(
        type: MaterialType.transparency,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
          side: BorderSide(color: context.colorScheme.onPrimary),
        ),
        clipBehavior: Clip.hardEdge,
        child: TabBar(
          controller: controller,
          tabs: tabs,
          indicator: BoxDecoration(
            color: context.colorScheme.secondary,
            borderRadius: BorderRadius.circular(40),
          ),
          isScrollable: true,
          padding: const EdgeInsets.all(4),
          labelPadding: const EdgeInsets.symmetric(horizontal: 40),
          labelColor: context.colorScheme.onSecondary,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(52);
}

class CommonTabBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController controller;
  final List<Tab> tabs;
  final bool isScrollable;
  final Color? backgroundColor;
  final Color? selectedTabColor;
  final Color? unselectedTabColor;
  final ValueChanged? onTap;
  final EdgeInsetsDirectional? padding;
  final Color? borderColor;

  const CommonTabBar({
    Key? key,
    required this.controller,
    required this.tabs,
    this.isScrollable = false,
    this.backgroundColor,
    this.selectedTabColor,
    this.unselectedTabColor,
    this.onTap,
    this.padding,
    this.borderColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox.fromSize(
      size: preferredSize,
      child: Material(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(25) ),
        // borderRadius: isScrollable ? BorderRadius.zero : BorderRadius.circular(0),
     /*   color: context.watch<AppProvider>().brightness == Brightness.light
            ? AppColor.beige.withOpacity(0.2)
            : AppColor.beige.withOpacity(0.05),*/
        color: AppColor.lightGrey,
        child: TabBar(
          onTap: onTap,
          padding: padding ?? EdgeInsetsDirectional.zero,
          labelStyle: Theme.of(context).textTheme.displayMedium,
         // labelColor: context.colorScheme.onPrimary,
          //unselectedLabelStyle: Theme.of(context).textTheme.displayMedium?.copyWith(color: context.colorScheme.onTertiary),
          controller: controller,
          labelColor: context.colorScheme.primary,
          unselectedLabelColor: context.colorScheme.onSecondary,
          isScrollable: isScrollable,
          indicator: isScrollable
              ? BoxDecoration(
                  // shape: BoxShape.circle,
                  borderRadius: BorderRadius.circular(20),
            color: context.colorScheme.background,
                )
              : BoxDecoration(
                  // shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(20),
            color: context.colorScheme.background,
                  // border: Border.all(color: borderColor ?? AppColor.primary),
                ),
          tabs: List.generate(
            controller.length,
            (index) => isScrollable
                ? AnimatedBuilder(
                    animation: controller,
                    builder: (context, _) {
                      return Material(
                        animationDuration: const Duration(milliseconds: 200),
                        clipBehavior: Clip.hardEdge,
                        textStyle: DefaultTextStyle.of(context).style,
                        color: (controller.animation?.value.round() ?? controller.index) == index
                            ? selectedTabColor ?? Colors.transparent
                            : unselectedTabColor ?? Colors.transparent,
                        //borderRadius: BorderRadius.circular(0),
                        child: Container(
                          width: isScrollable ? null : double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 4, horizontal: isScrollable ? 18 : 8),
                          child: Tab(
                            height: tabs[index].height ?? 40,
                            text: tabs[index].text,
                          ),
                        ),
                      );
                    },
                  )
                : Container(
                    width: isScrollable ? null : double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 4, horizontal: isScrollable ? 24 : 8),
                    child: Tab(
                      height: tabs[index].height ?? 40,
                      text: tabs[index].text,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(52);
}
