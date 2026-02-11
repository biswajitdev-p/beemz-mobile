import 'package:beemz/common/perosnal_global_notification.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/business_employee_availability/business_employee_availability_view.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:beemz/ui/contact/parent_guardian_request/parent_guardian_request_view.dart';
import 'package:beemz/ui/contact/reference_request/reference_request_view.dart';
import 'package:beemz/ui/contact/request/request_view.dart';
import 'package:beemz/ui/employee_availability/assign_business_employee_view.dart';
import 'package:beemz/ui/employee_leaves/employee_leaves_view.dart';
import 'package:beemz/ui/employee_request/employee_request_view.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/feed/comment_view/comment_view.dart';
import 'package:beemz/ui/feed/other_post/other_post_view.dart';
import 'package:beemz/ui/home/trackTraceModel.dart';
import 'package:beemz/ui/individual_signup/reference/create_reference_view.dart';
import 'package:beemz/ui/individual_signup/register_id_verification_view.dart';
import 'package:beemz/ui/my_activity/my_activity_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/profile/trust_setting/trust_setting_view.dart';
import 'package:beemz/ui/trace/trace_request.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_badge/flutter_app_badge.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'notification_provider.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  static const String routeName = "/notification_view";

  static Widget builder(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as int;
    return ChangeNotifierProvider(
      create: (context) =>
          NotificationProvider(context, notificationCount: args),
      child: const NotificationView(),
    );
  }

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: context.read<NotificationProvider>().onUpdate,
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).notification),
          actions: [
            if (context
                .watch<NotificationProvider>()
                .notificationList
                .isNotEmpty) ...[
              InkWell(
                onTap: () {
                  context.read<NotificationProvider>().readAllNotification();
                },
                child: const AppImage.asset(
                  AppImages.doubleCheck,
                  height: 18,
                  width: 18,
                  color: AppColor.white,
                ),
              ),
              const Gap(12),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AppDialog(
                      title: S.of(context).confirmation,
                      subTitle: "sure you want to delete all notifications?",
                      positiveButton: AppDialogButton(
                          label: S.of(context).btnCancel,
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                      negativeButton: AppDialogButton(
                        label: S.of(context).yes,
                        onPressed: () {
                          Navigator.of(context).pop();
                          context
                              .read<NotificationProvider>()
                              .clearNotification();
                        },
                      ),
                    ),
                  );
                },
                child: const AppImage.asset(
                  AppImages.delete,
                  height: 18,
                  width: 18,
                  color: AppColor.white,
                ),
              ),
              const Gap(8),
            ],
          ],
        ),
        body: Consumer<NotificationProvider>(builder: (context, value, child) {
          return ValueListenableBuilder(
              valueListenable: value.isLoading,
              builder: (context, isLoading, _) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    (!value.isLoading.value)
                        ? (value.notificationList.isNotEmpty)
                            ? Expanded(
                                child: RefreshIndicator(
                                  onRefresh: context
                                      .read<NotificationProvider>()
                                      .onRefresh,
                                  child: ListView.separated(
                                      padding: EdgeInsetsDirectional.only(
                                          top: 20,
                                          bottom: context.bottomPadding + 20,
                                          start: 20,
                                          end: 20),
                                      controller: value.scrollController,
                                      itemBuilder: (context, index) {
                                        var data =
                                            value.notificationList[index];

                                        // Log.debug(
                                        //     "data :: ${data.notification?.title}:${Singletons.I.environment.config.imageUrl}${!data.senderInfo!.image.isNullOrEmpty ? data.senderInfo!.image : data.businessInfo?.image}");

                                        return SizedBox(
                                          child: ListTile(
                                            onTap: () {
                                              value.onNotificationClick(
                                                  data: data);
                                            },
                                            contentPadding: EdgeInsets.zero,
                                            dense: true,
                                            leading: SizedBox(
                                              height: 44,
                                              width: 44,
                                              child: value.isSystemNotification(
                                                      type:
                                                          data.chatData?.type ??
                                                              "0")
                                                  ? SvgPicture.asset(
                                                      AppImages.appLogo,
                                                      height: 36,
                                                      width: 36,
                                                    )
                                                  : AppImage.squareNetwork(
                                                      // "${Singletons.I.environment.config.imageUrl}${!data.senderInfo!.image.isNullOrEmpty ? data.senderInfo!.image : data.businessInfo?.image}",
                                                      value.getImage(data),
                                                      radius: 15),
                                            ),
                                            title: Text(
                                              data.notification?.title ?? "",
                                              style: context
                                                  .textTheme.headlineLarge
                                                  ?.copyWith(
                                                      color: data.isRead
                                                          ? AppColor.colorGrey
                                                          : AppColor.black,
                                                      fontSize: 14),
                                            ),
                                            subtitle: (data.notification
                                                            ?.body ??
                                                        "")
                                                    .isNotEmpty
                                                ? Text(
                                                    data.notification?.body ??
                                                        "",
                                                    style: context
                                                        .textTheme.bodyLarge
                                                        ?.copyWith(
                                                            color: data.isRead
                                                                ? AppColor
                                                                    .colorGrey
                                                                : AppColor
                                                                    .black,
                                                            fontSize: 12),
                                                  )
                                                : null,
                                          ),
                                        );
                                      },
                                      separatorBuilder: (context, index) =>
                                          const Divider(
                                              height: 10,
                                              color: AppColor.lightGray),
                                      itemCount: value.notificationList.length),
                                ),
                              )
                            : Center(
                                child: Text(
                                  S.of(context).noNotificationsAvailable,
                                  style: context.textTheme.headlineLarge
                                      ?.copyWith(
                                          color: AppColor.black, fontSize: 14),
                                ),
                              )
                        : Center(
                            child: SafeArea(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const AppImage.asset(
                                    AppImages.notifications,
                                    height: 60,
                                    width: 60,
                                    color: AppColor.lightGray,
                                    fit: BoxFit.cover,
                                  ),
                                  const Gap(20),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.5,
                                    child: const Center(
                                      child:
                                          CircularProgressIndicator.adaptive(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                  ],
                );
              });
        }),
      ),
    );
  }
}
