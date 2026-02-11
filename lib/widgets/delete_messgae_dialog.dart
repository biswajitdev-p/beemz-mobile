import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:flutter/material.dart';

class DeleteMessageConfirmationDialog extends StatelessWidget {
  final String subtitle;
  final String? heading;
  final VoidCallback? negativeButton;
  const DeleteMessageConfirmationDialog({Key? key, required this.subtitle, this.negativeButton, this.heading}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: heading ?? S.of(context).confirmation,
      subTitle: subtitle,
      positiveButton: AppDialogButton(
          label: "no",
          onPressed: (){
            Navigator.of(context).pop();
          }),
      negativeButton: AppDialogButton(
          label: "yes",
          onPressed: negativeButton),
    );
  }
}