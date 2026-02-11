import 'dart:math';

import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';
import 'package:beemz/widgets/common_app_bar.dart';

class CommonBottomSheetBuilder extends StatelessWidget {
  final WidgetBuilder builder;
  final String? title;
  final String? desc;
  final Widget? image;
  final VoidCallback? onCancel;
  final CommonBottomSheetButton? button;

  const CommonBottomSheetBuilder({
    Key? key,
    this.title,
    this.desc,
    this.image,
    required this.builder,
    this.onCancel,
    this.button,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          alignment: AlignmentDirectional.topEnd,
          padding: const EdgeInsetsDirectional.only(end: 8, top: 8),
          child: const CloseIcon(),
        ),
        if (image != null) ...[
          Center(
            child: SizedBox.square(
              dimension: 184,
              child: image,
            ),
          ),
          const Gap(8),
        ],
        if (!title.isNullOrEmpty && !desc.isNullOrEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0, 16.0, 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!title.isNullOrEmpty)
                  Text(title!, style: context.textTheme.headlineMedium),
                if (!desc.isNullOrEmpty) ...[
                  const Gap(8),
                  Text(desc!, style: context.textTheme.bodyLarge),
                ],
              ],
            ),
          ),
        Flexible(
          child: Builder(builder: builder),
        ),
        if (button != null)
          Card(
            elevation: 0,
            shape:
                const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            child: IntrinsicHeight(
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.fromLTRB(
                    16,
                    8,
                    16,
                    8 +
                        max(context.bottomPadding,
                            context.mediaQueryInsets.bottom)),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: button?.primary),
                  onPressed: button?.onPressed,
                  child: Text(
                    button?.label ?? "",
                    style: TextStyle(color: button?.labelColor),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class CommonBottomSheetButton {
  final String label;
  final VoidCallback? onPressed;
  final Color? primary;
  final Color labelColor;

  CommonBottomSheetButton(
      {required this.label,
      required this.onPressed,
      this.primary,
      this.labelColor = AppColor.onPrimary});
}

class CloseIcon extends StatelessWidget {
  final VoidCallback? onPressed;

  const CloseIcon({Key? key, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ActionIcon(
      onPressed: onPressed ?? Navigator.of(context).pop,
      icon: Icon(
        Icons.close,
        color: context.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
