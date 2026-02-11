import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';

part 'chat_setting_provider.dart';

class ChatSettingView extends StatefulWidget {
  static const String routeName = "chat_setting_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ChatSettingProvider(
        context,
      ),
      child: const ChatSettingView(),
    );
  }

  const ChatSettingView({Key? key}) : super(key: key);

  @override
  State<ChatSettingView> createState() => _ChatSettingViewState();
}

class _ChatSettingViewState extends State<ChatSettingView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).chatSetting),
      ),
      body: Container(
        padding: EdgeInsetsDirectional.only(
          start: 16,
          end: 16,
          top: 16,
          bottom: (context.bottomPadding + 16),
        ),
        child: Column(
          children: [
            permissionItemNew(context.watch<ChatSettingProvider>().acceptMessagesFromPublic,
                title: S.of(context).acceptChatsmessagesFromPublicunknownUsers,
                onChangeYes: (p0) => context.read<ChatSettingProvider>().onChange("messageFromPublic", p0),
                onChangeNo: (p0) => context.read<ChatSettingProvider>().onChange("messageFromPublic", p0)),
            const Gap(20),
            permissionItemNew(context.watch<ChatSettingProvider>().acceptMessagesFromContactList,
                title: S.of(context).acceptChatsmessagesFromUsersOnTheirPhoneContactList,
                onChangeYes: (p0) => context.read<ChatSettingProvider>().onChange("messageFromContact", p0),
                onChangeNo: (p0) => context.read<ChatSettingProvider>().onChange("messageFromContact", p0)),
            const Gap(20),
          ],
        ),
      ),
    );
  }

  permissionItemNew(
    ChatSettingChoice character, {
    required String title,
    bool isCheckBox = false,
    Function(ChatSettingChoice?)? onChangeYes,
    Function(ChatSettingChoice?)? onChangeNo,
  }) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        title,
        style: context.textTheme.titleMedium,
      ),
      const Gap(12),
      Row(mainAxisSize: MainAxisSize.min, children: [
        Row(
          children: [
            SizedBox(
              height: 24,
              width: 24,
              child: Radio<ChatSettingChoice>(
                value: ChatSettingChoice.Yes,
                groupValue: character,
                onChanged: onChangeYes,
              ),
            ),
            const Gap(4),
            Text(
              S.of(context).yes,
              style: context.textTheme.titleMedium?.copyWith(
                  color:
                      character.name == "Yes" ? context.colorScheme.onSecondary : context.colorScheme.surfaceVariant),
            )
          ],
        ),
        const Gap(20),
        Row(
          children: [
            SizedBox(
              height: 24,
              width: 24,
              child: Radio<ChatSettingChoice>(
                value: ChatSettingChoice.No,
                groupValue: character,
                onChanged: onChangeNo,
              ),
            ),
            const Gap(4),
            Text(
              S.of(context).no,
              style: context.textTheme.titleMedium?.copyWith(
                  color: character.name == "No" ? context.colorScheme.onSecondary : context.colorScheme.surfaceVariant),
            )
          ],
        ),
      ]),
    ]);
  }
}
