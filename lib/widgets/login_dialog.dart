import 'package:beemz/common/status_name.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:flutter/material.dart';

class LoginDialog extends StatelessWidget {
  const LoginDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: S.of(context).alert,
      subTitle: S.of(context).signUpOrLoginToAccessChatTrackTraceAnd,
      positiveButton: AppDialogButton(
          label: S.of(context).no,
          onPressed: () {
            Navigator.pop(context);
          }),
      negativeButton: AppDialogButton(
          label: S.of(context).yes,
          onPressed: () {
            Navigator.of(context).pushNamedAndRemoveUntil(LoginView.routeName, (route) => false);
          }),
    );
  }
}

class RequestDialog extends StatelessWidget {
  final String? desc;
  final String? title;
  final String? id;
  final String? mobile;
  const RequestDialog({Key? key, this.title,this.desc, this.id, this.mobile}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: title ?? S.of(context).alert,
      subTitle: desc ?? S.of(context).yourDeleteRequestIsUnderProcessIfCancelTheDelete,
      positiveButton: AppDialogButton(
          label: S.of(context).cancel,
          onPressed: () {
            Navigator.pop(context);
          }),
      negativeButton: AppDialogButton(
          label: S.of(context).request,
          onPressed: () {
            cancelRequestEmail(id: id ?? "", isFromBusiness: false, mobile: mobile ?? "");
            Navigator.pop(context);
          }),
    );
  }
}
