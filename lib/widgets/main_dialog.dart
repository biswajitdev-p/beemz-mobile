import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';
import 'package:beemz/widgets/widgets.dart';

class MainDialog extends StatelessWidget {
  final String title;
  final String? subTitle;
  final String content;
  final String contentImage;
  final AppDialogButton primaryButton;
  final AppDialogButton? secondaryButton;

  const MainDialog({
    Key? key,
    required this.title,
    required this.content,
    required this.contentImage,
    required this.primaryButton,
    this.subTitle,
    this.secondaryButton,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var dialogTheme = context.theme.dialogTheme;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 8, end: 8),
              child: Text(
                title,
                style: dialogTheme.titleTextStyle,
                textAlign: TextAlign.center,
              ),
            ),
            const Gap(16),
            Center(
              child: ElevatedButton(
                onPressed: primaryButton.onPressed ?? () => Navigator.of(context).pop(true),
                child: Center(child: Text(primaryButton.label)),
              ),
            ),
            const Gap(16),
            InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppImage.squareAsset(contentImage),
                  Text(content,
                      textAlign: TextAlign.center,
                      style:
                          const TextStyle(color: AppColor.textPrimaryLight, fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            if (secondaryButton != null) ...[
              const Gap(24),
              const Divider(),
              const Gap(24),
              if (subTitle != null)
                Text(subTitle!,
                    style: const TextStyle(fontSize: 20, color: AppColor.dark, fontWeight: FontWeight.w700)),
              const Gap(16),
              Center(
                child: ElevatedButton(
                  onPressed: secondaryButton!.onPressed,
                  child: Center(child: Text(secondaryButton!.label)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
