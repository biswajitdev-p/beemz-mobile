import 'package:beemz/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class AppDialog extends StatelessWidget {
  final String title;
  final String? subTitle;
  final AppDialogButton? positiveButton;
  final AppDialogButton? negativeButton;

  const AppDialog({
    Key? key,
    required this.title,
    this.subTitle,
    this.positiveButton,
    this.negativeButton,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var dialogTheme = context.theme.dialogTheme;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: dialogTheme.titleTextStyle, textAlign: TextAlign.center),
            const Gap(12),
            if (subTitle != null) Text(subTitle!, style: dialogTheme.contentTextStyle,textAlign: TextAlign.center,),
            const Gap(20),
            Row(
              children: [
                if (positiveButton != null)
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: AppColor.lightCard,
                      ).copyWith(shape: MaterialStateProperty.resolveWith<OutlinedBorder>((_) {
                        return RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0));
                      })),
                      onPressed: positiveButton!.onPressed ?? () => Navigator.of(context).pop(true),
                      child: Center(
                          child: Text(positiveButton!.label,
                              style: context.textTheme.displayMedium?.copyWith(
                                color: AppColor.beige,
                              ))),
                    ),
                  ),
                if (positiveButton != null && negativeButton != null) const Gap(12),
                if (negativeButton != null)
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: AppColor.beige,
                      ).copyWith(shape: MaterialStateProperty.resolveWith<OutlinedBorder>((_) {
                        return RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0));
                      })),
                      onPressed: negativeButton!.onPressed ?? () => Navigator.of(context).pop(false),
                      child: Center(
                          child: Text(
                        negativeButton!.label,
                        style: context.textTheme.displayMedium?.copyWith(
                          color: AppColor.white,
                        ),
                      )),
                    ),
                  ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

Future<T?> showAppDialog<T>({
  required BuildContext context,
  required String title,
  required String content,
  AppDialogButton? positiveButton,
  AppDialogButton? negativeButton,
  bool barrierDismissible = true,
  RouteSettings? routeSettings,
}) {
  return showDialog<T>(
    context: context,
    routeSettings: routeSettings,
    barrierDismissible: barrierDismissible,
    builder: (context) => AppDialog(
      title: title,
      subTitle: content,
      positiveButton: positiveButton,
      negativeButton: negativeButton,
    ),
  );
}
