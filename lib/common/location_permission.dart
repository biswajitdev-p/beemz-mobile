import 'package:beemz/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';

void locationPermissions(
  BuildContext context, {
    String title = "",
    String desc = "",
    String successButton = "",
  required void Function(bool isAllow) onSuccess,
}) {
  if (title.isEmpty){
    title = S.of(context).locationPermission;
    desc = S.of(context).locationPermissionDescription;
    successButton = S.of(context).allow;
  }
  showDialog(
      context: context,
      barrierDismissible: false,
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
                const Gap(12),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.colorScheme.surfaceVariant,
                        ),
                        onPressed: () {
                          onSuccess(false);
                          Navigator.of(context).pop();
                        },
                        child: Text(S.of(context).cancel),
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          onSuccess(true);
                          Navigator.of(context).pop();
                        },
                        child: Text(successButton),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      });
}
