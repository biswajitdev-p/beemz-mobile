import 'package:beemz/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';

void personalGlobalNotification(
  BuildContext context, {
    String title = "",
    String desc = "",
}) {
  showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: context.textTheme.displayLarge,
                ),
                const Gap(16),
                Text(
                  desc,
                  textAlign: TextAlign.center,
                  style: context.textTheme.labelLarge,
                ),
                const Gap(16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(S.of(context).btnOkay),
                ),
              ],
            ),
          ),
        );
      });
}
