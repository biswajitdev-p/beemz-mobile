import 'dart:convert';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:resources/resources.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as dr;

part 'send_local_share_provider.dart';

class SendLocalShareView extends StatefulWidget {
  const SendLocalShareView({Key? key}) : super(key: key);

  static const String routeName = "/send_local_share_view";

  static Widget builder(BuildContext context) {
    // var args = context.args as List<LocalShareMediaData>?;
    var args = context.args as LocalShareArguments;
    //  Log.debug("GetShareFilePath: $args");

    return ChangeNotifierProvider(
      create: (context) =>
          SendLocalShareProvider(context, localShareArguments: args),
      child: const SendLocalShareView(),
    );
  }

  @override
  State<SendLocalShareView> createState() => _SendLocalShareViewState();
}

class _SendLocalShareViewState extends State<SendLocalShareView> {
  int value = 0;

  @override
  void initState() {
    setState(() {
      value++;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: const Text(
          "send to...",
        ),
      ),
      body: Container(
        color: AppColor.white,
        child: Column(
          children: [
            const Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: TextFormField(
                controller:
                    context.read<SendLocalShareProvider>().searchController,
                textInputAction: TextInputAction.search,
                keyboardType: TextInputType.text,
                onChanged: context.read<SendLocalShareProvider>().searchData,
                decoration: InputDecoration(
                  hintText: MaterialLocalizations.of(context).searchFieldLabel,
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: context.colorScheme.surfaceVariant,
                  ),
                  prefixIcon: IconButton(
                    splashRadius: 24,
                    onPressed: () {},
                    icon: const Icon(Icons.search),
                  ),
                ),
              ),
            ),
            const Gap(16),
            Expanded(
              child: context
                      .watch<SendLocalShareProvider>()
                      .inboxSearchList
                      .isNotEmpty
                  ? ListView.separated(
                      itemCount: context
                          .watch<SendLocalShareProvider>()
                          .inboxList
                          .length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var inboxDetails = context
                            .read<SendLocalShareProvider>()
                            .inboxList[index];
                        return ListTile(
                          onTap: () {
                            context.read<SendLocalShareProvider>().onTap(index);
                          },
                          horizontalTitleGap: 12,
                          leading: Stack(
                            children: [
                              Material(
                                type: MaterialType.transparency,
                                borderRadius: BorderRadius.circular(100),
                                clipBehavior: Clip.hardEdge,
                                child: getUserImage(inboxDetails, size: 56),
                              ),
                              if (inboxDetails.isSelect == 1)
                                Positioned(
                                  right: -2,
                                  bottom: 2,
                                  child: Transform.translate(
                                    offset: const Offset(3, 4),
                                    child: Container(
                                      height: 26,
                                      padding:
                                          const EdgeInsetsDirectional.all(6),
                                      decoration: BoxDecoration(
                                        color: AppColor.green.shade600,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: AppColor.white, width: 2),
                                      ),
                                      child: const AppImage.asset(
                                          AppImages.right,
                                          color: AppColor.white),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          title: Text(
                            getUserName(inboxDetails),
                            style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500, fontSize: 14),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Gap(12),
                    )
                  : Center(
                      child: Text(
                        S.of(context).noChatFound,
                        style: context.textTheme.displayLarge
                            ?.copyWith(color: context.colorScheme.primary),
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: context
              .watch<SendLocalShareProvider>()
              .forwardInboxList
              .isNotEmpty
          ? FloatingActionButton(
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusDirectional.circular(30)),
              onPressed: () {
                if (context
                    .read<SendLocalShareProvider>()
                    .localShareArguments
                    .localShareMediaList
                    .isNotEmpty) {
                  context.read<SendLocalShareProvider>().uploadImageOrVideo(0);
                } else if ((context
                            .read<SendLocalShareProvider>()
                            .localShareArguments
                            .shareText ??
                        "")
                    .isNotEmpty) {
                  context.read<SendLocalShareProvider>().sendMessage();
                }
              },
              child: Container(
                height: 46,
                width: 46,
                padding: const EdgeInsetsDirectional.all(12),
                decoration: BoxDecoration(
                  color: context.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const AppImage.asset(
                  AppImages.send,
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
