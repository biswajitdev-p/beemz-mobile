import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';
import 'package:beemz/generated/l10n.dart';


class MessageTag extends StatelessWidget {

  final VoidCallback onTap;
  const MessageTag({Key? key, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
      ),
        color: AppColor.beige,
        elevation: 4,
        shadowColor: AppColor.lightBlue.withOpacity(0.6),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppImage.squareAsset(AppImages.message, color: AppColor.primary),
              const Gap(12),
              Text(
                S.of(context).message,
                style: context.textTheme.displayMedium?.copyWith(color: AppColor.primary),
              )
            ],
          ),
        ),
      ),
    );
  }
}
