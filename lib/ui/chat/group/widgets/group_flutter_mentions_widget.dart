import 'dart:math';

import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class GroupFlutterMentionsWidget extends StatelessWidget {
  final Key flutterMentionsKey;
  final List<Map<String, dynamic>> mentioneUserData;
  final GroupChatProvider groupChatProvider;

  const GroupFlutterMentionsWidget({
    required this.flutterMentionsKey,
    required this.mentioneUserData,
    required this.groupChatProvider,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FlutterMentions(
      key: flutterMentionsKey,
      suggestionPosition: SuggestionPosition.Top,
      mentions: [
        Mention(
          trigger: "@",
          style: const TextStyle(color: Colors.purple),
          suggestionBuilder: (data) {
            return (groupChatProvider.pref.userData?.id == data['id'])
                ? const SizedBox()
                : Container(
                  padding: const EdgeInsets.all(10.0),
                  margin: const EdgeInsets.only(left: 40),
                  color: Colors.transparent,
                  child: Row(
                    children: <Widget>[
                      data['photo'] != null && data['photo'] != ''
                          ? CircleAvatar(
                              backgroundImage: NetworkImage(
                                  '${Singletons.I.environment.config.imageUrl}${data['photo']}'),
                              backgroundColor: Colors.grey,
                            )
                          : CircleAvatar(
                              backgroundColor: Colors.grey.withOpacity(0.5),
                              child: const Icon(Icons.person,
                                  color: AppColor.black),
                            ),
                      const SizedBox(width: 10.0),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '${data['display']}',
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w600),
                          ),
                          if (data['userName'] != null)
                            Text(
                              '@${data['userName']}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColor.grey,
                              ),
                            ),
                        ],
                      )
                    ],
                  ),
                );
          },
          data: mentioneUserData,
        ),
      ],
      minLines: 1,
      maxLines: 3,
      maxLength: 10000,
      style: const TextStyle(
          fontSize: 14,
          color: AppColor.textPrimary,
          fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        counterText: "",
        contentPadding: const EdgeInsetsDirectional.only(
            start: 28, end: 0, top: 20, bottom: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: context.colorScheme.outline, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: context.colorScheme.outline, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: context.theme.primaryColor),
        ),
        hintText: context.l10n.writeAMessage,
        suffixIcon:
            // groupChatProvider.isAttachmentSending
            //     ? Transform.rotate(
            //         angle: -3 * pi / 4,
            //         child: Icon(Icons.attachment,
            //             color: AppColor.colorGrey.withOpacity(0.5)),
            //       )
            //     :
            Theme(
          data: ThemeData.from(
              useMaterial3: false, colorScheme: context.colorScheme),
          child: PopupMenuButton(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            child: Transform.rotate(
              angle: -3 * pi / 4,
              child: const Icon(Icons.attachment, color: AppColor.enable),
            )
            /*const AppImage.asset(
                                                              AppImages.chatAttachment,
                                                              height: 24,
                                                            )*/
            ,
            onSelected: (PopupMenuData item) {
              groupChatProvider.selectAttachment(item.id);
            },
            itemBuilder: (ctx) => groupChatProvider.popUpMenu
                .map(
                  (e) => PopupMenuItem(
                    enabled: true,
                    value: e,
                    child: Row(
                      children: [
                        AppImage.asset(
                          e.image,
                          color: context.colorScheme.onSurfaceVariant,
                          fit: BoxFit.cover,
                          height: 15,
                          width: 15,
                        ),
                        const Gap(8),
                        Text(
                          e.name.toString(),
                          style: context.textTheme.labelLarge?.copyWith(
                              fontSize: 14,
                              color: context.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
      onTap: () {
        groupChatProvider.setFocus();
      },
      onChanged: groupChatProvider.onChangeValue,
      onSubmitted: (value) {
        groupChatProvider.onSendMessageButtonTap();
      },
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.send,
    );
  }
}
