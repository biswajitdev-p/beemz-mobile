import 'dart:async';
import 'dart:io';

import 'package:beemz/app/route.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/main.dart';
import 'package:beemz/ui/add_address/add_address_view.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/bulk_address/bulk_address_view.dart';
import 'package:beemz/ui/business_employee_availability/business_employee_availability_view.dart';
import 'package:beemz/ui/business_signup/business_ads/business_ads_view.dart';
import 'package:beemz/ui/business_signup/business_permission/business_permission_view.dart';
import 'package:beemz/ui/business_signup/business_referennce/business_references_view.dart';
import 'package:beemz/ui/business_signup/id_verification/business_id_verification_view.dart';
import 'package:beemz/ui/business_signup/profile/business_profile_view.dart';
import 'package:beemz/ui/chat/archive_chat/archive_chat.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/chat_settings/chat_setting_view.dart';
import 'package:beemz/ui/chat/group/group_chat_view.dart';
import 'package:beemz/ui/chat/group_chat_details/group_chat_details_view.dart';
import 'package:beemz/ui/chat/inbox_list_view.dart';
import 'package:beemz/ui/chat/normal/chat_contact/send_chat_contact_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/chat/normal/share_message/share_message_view.dart';
import 'package:beemz/ui/chat/open_share_media_view.dart';
import 'package:beemz/ui/chat/send_local_share_view.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:beemz/ui/contact/my_contact/my_contact_view.dart';
import 'package:beemz/ui/contact/parent_guardian_request/parent_guardian_request_view.dart';
import 'package:beemz/ui/contact/reference_request/reference_request_view.dart';
import 'package:beemz/ui/contact/request/request_view.dart';
import 'package:beemz/ui/contact/select_contact_view.dart';
import 'package:beemz/ui/contact_us_view.dart';
import 'package:beemz/ui/email_verify/email_verify_view.dart';
import 'package:beemz/ui/employee_availability/employee_availability_view.dart';
import 'package:beemz/ui/employee_availability/employee_unavailability_new_view.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/employee_leaves/employee_leaves_view.dart';
import 'package:beemz/ui/employee_leaves/leave_request_filter/leave_request_filter_view.dart';
import 'package:beemz/ui/employee_request/employee_request_view.dart';
import 'package:beemz/ui/employee_suggestions/employee_suggestions_view.dart';
import 'package:beemz/ui/event_request/event_request_view.dart';
import 'package:beemz/ui/event_ui/create_event/create_event_view.dart';
import 'package:beemz/ui/event_ui/create_event/select_invite_people/select_invite_people_view.dart';
import 'package:beemz/ui/event_ui/event_create_cancel_view.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/event_ui/event_history/event_filter_view.dart';
import 'package:beemz/ui/event_ui/event_history/event_history_view.dart';
import 'package:beemz/ui/event_ui/event_location_map/event_location_map_view.dart';
import 'package:beemz/ui/event_ui/guest_list/guest_list_view.dart';
import 'package:beemz/ui/event_ui/invite_people/invite_people_view.dart';
import 'package:beemz/ui/feed/create_post/create_post.dart';
import 'package:beemz/ui/feed/live_view/live_view.dart';
import 'package:beemz/ui/feed/my_post/my_post.dart';
import 'package:beemz/ui/feed/other_post/other_post_view.dart';
import 'package:beemz/ui/feed/post_filtter/post_filter.dart';
import 'package:beemz/ui/feed/post_view/post_view.dart';
import 'package:beemz/ui/filter/filter_view.dart';
import 'package:beemz/ui/forgot_password/forgot_password_view.dart';
import 'package:beemz/ui/global_user/global_user_view.dart';
import 'package:beemz/ui/group_info/group_info_view.dart';
import 'package:beemz/ui/group_members/group_members_view.dart';
import 'package:beemz/ui/home/business_employee_list_view.dart';
// import 'package:beemz/ui/home/example_check.dart';
import 'package:beemz/ui/home/home_page_view.dart';
import 'package:beemz/ui/individual_signup/change_mobile_email/change_mobile_email_view.dart';
import 'package:beemz/ui/individual_signup/home_address/home_address_view.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/ui/individual_signup/permissions/chat_permission_view.dart';
import 'package:beemz/ui/individual_signup/permissions/designation_permission_view.dart';
import 'package:beemz/ui/individual_signup/permissions/location_permission_view.dart';
import 'package:beemz/ui/individual_signup/permissions/visibility_permission_view.dart';
import 'package:beemz/ui/individual_signup/personal_profile_complete/personal_profile_complete.dart';
import 'package:beemz/ui/individual_signup/personal_profile_complete/photos_permission_view.dart';
import 'package:beemz/ui/individual_signup/reference/create_reference_view.dart';
import 'package:beemz/ui/individual_signup/register_id_verification_view.dart';
import 'package:beemz/ui/introduction/intro_screen.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/multiple_business_address/business_address_map/business_map_view.dart';
import 'package:beemz/ui/multiple_business_address/multiple_business_address.dart';
import 'package:beemz/ui/my_activity/my_activity_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/ui/new_password/new_password_view.dart';
import 'package:beemz/ui/notification/notification_view.dart';
import 'package:beemz/ui/other/other_view.dart';
import 'package:beemz/ui/other_profile/all_business_location/all_business_location_map_view.dart';
import 'package:beemz/ui/other_profile/my_event/my_event_list_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/ui/otp_verify/otp_verify_view.dart';
import 'package:beemz/ui/profile/accounts/accounts_view.dart';
import 'package:beemz/ui/profile/app_setting/app_settings_view.dart';
import 'package:beemz/ui/profile/business_contact/business_contact_view.dart';
import 'package:beemz/ui/profile/perosnal_request/personal_request_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/ui/profile/report_issue/report_issue_view.dart';
import 'package:beemz/ui/profile/track_trace/track_trace_view.dart';
import 'package:beemz/ui/profile/trust_setting/trust_setting_view.dart';
import 'package:beemz/ui/select_members/select_members_view.dart';
import 'package:beemz/ui/sign_up/register_view.dart';
import 'package:beemz/ui/trace/trace_request.dart';
import 'package:beemz/ui/user/user_view.dart';
import 'package:beemz/ui/version/version_view.dart';
import 'package:beemz/widgets/common/deeplinking.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:helpers/helpers.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../ui/business_employee/business_employee_view.dart';
import '../ui/employee_availability/assign_business_employee_view.dart';
import '../ui/feed/comment_view/comment_view.dart';
import '../ui/feed/feed_view.dart';
import '../ui/group_details/group_details_view.dart';
import '../ui/individual_signup/business_registration_step_two_view.dart';
import '../ui/individual_signup/register_references_view.dart';
import '../ui/individual_signup/register_step_one_view.dart';
import '../ui/individual_signup/register_step_three_view.dart';
import '../ui/individual_signup/register_step_two_view.dart';
import '../ui/individual_signup/selfie_verification/selfie_verification_view.dart';
import '../ui/new_chat/new_chat_view.dart';
import '../ui/record_audio/recoed_audio_view.dart';
import '../ui/splash_screen/splash_screen.dart';
import '../ui/success/profile_success_view.dart';
import 'package:background_downloader/background_downloader.dart'
    as background_downloader;

part 'app_provider.dart';

part 'notification_provider.dart';

class BeemzApp extends StatefulWidget {
  final ConnectivityHelper connectivityHelper;
  final DeeplinkHelper deeplinkHelper;
  final String? initialRoute;
  final GlobalKey<NavigatorState> navigatorKey;

  @override
  State<BeemzApp> createState() => _BeemzAppState();

  const BeemzApp({
    super.key,
    required this.connectivityHelper,
    required this.deeplinkHelper,
    this.initialRoute,
    required this.navigatorKey,
  });
}

class _BeemzAppState extends State<BeemzApp> with WidgetsBindingObserver {
  final AppRouteGenerator _routeGenerator =
      AppRouteGenerator(pref: Singletons.I.pref);

  @override
  void initState() {
    super.initState();
    WidgetsFlutterBinding.ensureInitialized();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      WidgetsBinding.instance.addObserver(this);
      context.hideKeyboard();
      // Singletons.I.connectivityHelper.initialize();
      // DeeplinkHelper.initPlatformState(deepLinkCallBack: onDeepLinkCallback);

      widget.deeplinkHelper
          .initPlatformState(deepLinkCallBack: onDeepLinkCallback);
    });

    //* Registering a callback and configure notifications
    // background_downloader.FileDownloader()
    //     .registerCallbacks(
    //       taskNotificationTapCallback: (task, notificationType) =>
    //           myNotificationTapCallback(task, notificationType),
    //     )
    //     .configureNotificationForGroup(
    //         background_downloader.FileDownloader.defaultGroup,
    //         //* For the main download button
    //         //* which uses 'enqueue' and a default group
    //         running: const background_downloader.TaskNotification(
    //             'Transfering...',
    //             'File: {filename} - {progress} - speed {networkSpeed} and {timeRemaining} remaining'),
    //         complete: const background_downloader.TaskNotification(
    //             'Transfer complete', 'File: {filename}'),
    //         error: const background_downloader.TaskNotification(
    //             'Transfer failed', ' {filename}'),
    //         paused: const background_downloader.TaskNotification(
    //             'Transfer', 'Paused with metadata {metadata}'),
    //         progressBar: true)
    //     .configureNotification(
    //         running: const background_downloader.TaskNotification(
    //             '{numFinished} out of {numTotal}', 'Progress = {progress}'),
    //         error: const background_downloader.TaskNotification(
    //             'Error', '{numFailed}/{numTotal} failed'),
    //         // for the 'Download & Open' dog picture
    //         // which uses 'download' which is not the .defaultGroup
    //         // but the .await group so won't use the above config
    //         complete: const background_downloader.TaskNotification(
    //             'Transfer complete', 'File: {filename}'),
    //         tapOpensFile: false,
    //         progressBar: true);
  }

  void myNotificationTapCallback(background_downloader.Task task,
      background_downloader.NotificationType notificationType) {
    debugPrint(
        'Tapped notification $notificationType for taskId ${task.taskId}');
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.connectivityHelper.dispose();
    super.dispose();
  }

  @override
  void activate() {
    super.activate();
  }

  @override
  void deactivate() {
    super.deactivate();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        Singletons.I.eventBus.fire("app_in_foreground");
        Singletons.I.eventBus.fire(AppConstants.checkLocationTimeDifference);
        // Log.debug("CheckIsnotificationClick: ${Singletons.I.pref.isLocationNotificationClick}");
        if (Singletons.I.pref.isLocationNotificationClick) {
          Singletons.I.eventBus.fire(AppConstants.backgroundNotificationFetch);
        } else if (Singletons.I.pref.personalGlobalNotification != null) {
          Singletons.I.eventBus.fire(
              AppConstants.openPersonalGlobalNotificationDialog,
              Singletons.I.pref.personalGlobalNotification);
        }
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        Singletons.I.eventBus.fire("app_in_background");
        break;
    }
    super.didChangeAppLifecycleState(state);
  }

  void onDeepLinkCallback(Uri uri) {
    debugPrint("onDeepLinkCallback -> uri : $uri");
    debugPrint("onDeepLinkCallback -> uri : ${uri.path.contains("/socials/")}");
    debugPrint("onDeepLinkCallback -> uri : ${uri.path}");

    // Navigator.of(context).pushReplacementNamed(FeedView.routeName);

    // if (!Platform.isIOS) {
    //  // Log.debug(widget.navigatorKey.currentState);
    //   return;
    //   //widget.navigatorKey.currentState?.pushNamed(uri.toString());
    // }
    debugPrint('onDeepLinkCallback 111111----------------------->>>>>> ');

    if (uri.path.contains("/socials/")) {
      debugPrint('onDeepLinkCallback 22222----------------------->>>>>> ');

      // Log.debug("GetSocialsFromDeepLink");
      final urlList = uri.path.split("/socials/");
      var postId = urlList[1];
      // Log.debug("GetSocialsFromDeepLink: $postId");
      widget.navigatorKey.currentState?.pushNamed(OtherPostView.routeName,
          arguments: OtherPostArgument(postId: postId, isRepost: true));
    } else if (uri.path.contains("/events/")) {
      debugPrint('onDeepLinkCallback 333333----------------------->>>>>> ');

      final urlList = uri.path.split("/events/");
      var eventId = urlList[1];
      // Log.debug("GetEventsFromDeepLink: $eventId");
      widget.navigatorKey.currentState?.pushNamed(EventDetailView.routeName,
          arguments: EventArgument(id: eventId));
    } else {
      debugPrint('onDeepLinkCallback 444444----------------------->>>>>> ');
    }
  }

  String get initialRoute {
    var pref = Singletons.I.pref;
    if (pref.isLogin || pref.isGuestLogin) {
      return SplashScreen.routeName;
    } else {
      if (pref.isFirstTime) {
        return IntroScreen.routeName;
      } else {
        return LoginView.routeName;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context, listen: true);
    var inverseBrightness = appProvider.brightness == Brightness.light
        ? Brightness.dark
        : Brightness.light;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarBrightness: appProvider.brightness,
        statusBarIconBrightness: inverseBrightness,
        systemNavigationBarIconBrightness: inverseBrightness,
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarContrastEnforced: false,
        systemStatusBarContrastEnforced: false,
      ),
      child: Portal(
        child: MaterialApp(
          onGenerateTitle: (context) => context.l10n.appName,
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          onGenerateRoute: _routeGenerator,
          navigatorObservers: [appProvider.routeObserver],
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: appProvider.themeMode,
          // themeMode:  ThemeMode.dark,
          initialRoute: initialRoute,
          // routes: routes,
          locale: appProvider.locale,
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
        ),
      ),
    );
  }

  RouteSettings? _checkUniversalRoutes(String? routeName, dynamic arguments) {
    if (routeName == null || routeName.isEmpty) return null;
    final uri = Uri.parse(routeName);
    // Log.debug("widget.initialRoute :${routeName} ::${uri}");
    // Log.debug("widget.initialRoutePath :${uri.path}");
    if (uri.path.contains("/feed")) {
      // Log.debug("widget.initialRoute ::$routeName :: ${arguments}");

      return const RouteSettings(
        name: MainView.routeName,
        arguments: true,
      );
    }

    return null;
  }

  Map<String, WidgetBuilder> get routes => <String, WidgetBuilder>{
        // SplashScreen.routeName: SplashScreen.builder,
        LoginView.routeName: LoginView.builder,
        ForgotPasswordView.routeName: ForgotPasswordView.builder,
        EmailVerifyView.routeName: EmailVerifyView.builder,
        NewPasswordView.routeName: NewPasswordView.builder,
        RegisterView.routeName: RegisterView.builder,
        OtpVerifyView.routeName: OtpVerifyView.builder,
        IntroScreen.routeName: IntroScreen.builder,
        HomePageView.routeName: HomePageView.builder,
        RegisterStepOneView.routeName: RegisterStepOneView.builder,
        RegisterStepTwoView.routeName: RegisterStepTwoView.builder,
        RegisterStepThreeView.routeName: RegisterStepThreeView.builder,
        BusinessRegistrationStepTwo.routeName:
            BusinessRegistrationStepTwo.builder,
        SelectContactView.routeName: SelectContactView.builder,
        ProfileSuccessView.routeName: ProfileSuccessView.builder,
        LinkedContactView.routeName: LinkedContactView.builder,
        ProfileView.routeName: ProfileView.builder,
        RegistrationIdVerificationView.routeName:
            RegistrationIdVerificationView.builder,
        RegistrationReferencesView.routeName:
            RegistrationReferencesView.builder,
        RecordAudio.routeName: RecordAudio.builder,
        OtherView.routeName: OtherView.builder,
        MyContactView.routeName: MyContactView.builder,
        RequestView.routeName: RequestView.builder,
        ReferenceRequestView.routeName: ReferenceRequestView.builder,
        EmployeeSuggestionsView.routeName: EmployeeSuggestionsView.builder,
        AddAddressView.routeName: AddAddressView.builder,
        LocationView.routeName: LocationView.builder,
        BusinessProfile.routeName: BusinessProfile.builder,
        BusinessIdVerification.routeName: BusinessIdVerification.builder,
        BusinessPermissionView.routeName: BusinessPermissionView.builder,
        BusinessReferencesView.routeName: BusinessReferencesView.builder,
        BusinessAdsView.routeName: BusinessAdsView.builder,
        UserView.routeName: UserView.builder,
        MultipleBusinessAddress.routeName: MultipleBusinessAddress.builder,
        BusinessEmployeeView.routeName: BusinessEmployeeView.builder,
        OtherProfileView.routeName: OtherProfileView.builder,
        FilterView.routeName: FilterView.builder,
        InboxListView.routeName: InboxListView.builder,
        ChatSettingView.routeName: ChatSettingView.builder,
        ChatView.routeName: ChatView.builder,
        BusinessChatView.routeName: BusinessChatView.builder,
        GroupChatView.routeName: GroupChatView.builder,
        MapRouteView.routeName: MapRouteView.builder,
        BusinessEmployeeListView.routeName: BusinessEmployeeListView.builder,
        MyActivityView.routeName: MyActivityView.builder,
        MyLocationMapView.routeName: MyLocationMapView.builder,
        GroupInfoView.routeName: GroupInfoView.builder,
        NewChatView.routeName: NewChatView.builder,
        SelectMembersView.routeName: SelectMembersView.builder,
        GroupDetailsView.routeName: GroupDetailsView.builder,
        GroupMembersView.routeName: GroupMembersView.builder,
        TraceRequestView.routeName: TraceRequestView.builder,
        CreateReferenceView.routeName: CreateReferenceView.builder,
        GroupChatDetailsView.routeName: GroupChatDetailsView.builder,
        MainView.routeName: MainView.builder,
        HomeAddressView.routeName: HomeAddressView.builder,
        SelfieVerificationView.routeName: SelfieVerificationView.builder,
        BusinessMapView.routeName: BusinessMapView.builder,
        EmployeeAvailabilityView.routeName: EmployeeAvailabilityView.builder,
        EmployeeRequestView.routeName: EmployeeRequestView.builder,
        EmployeeContactView.routeName: EmployeeContactView.builder,
        TrackHistoryView.routeName: TrackHistoryView.builder,
        VersionView.routeName: VersionView.builder,
        AssignBusinessEmployeeView.routeName:
            AssignBusinessEmployeeView.builder,
        ChangeMobileEmailView.routeName: ChangeMobileEmailView.builder,
        FeedView.routeName: FeedView.builder,
        CommentView.routeName: CommentView.builder,
        LiveView.routeName: LiveView.builder,
        CreatePost.routeName: CreatePost.builder,
        BulkAddressView.routeName: BulkAddressView.builder,
        GlobalUserView.routeName: GlobalUserView.builder,
        TrustSettingView.routeName: TrustSettingView.builder,
        TrackTraceView.routeName: TrackTraceView.builder,
        AppSettingsView.routeName: AppSettingsView.builder,
        BusinessContactView.routeName: BusinessContactView.builder,
        ParentGuardianRequestView.routeName: ParentGuardianRequestView.builder,
        AllBusinessLocationMapView.routeName:
            AllBusinessLocationMapView.builder,
        PersonalRequestView.routeName: PersonalRequestView.builder,
        NotificationView.routeName: NotificationView.builder,
        ReportIssueView.routeName: ReportIssueView.builder,
        SendChatContactView.routeName: SendChatContactView.builder,
        ShareMessageView.routeName: ShareMessageView.builder,
        ArchiveChatView.routeName: ArchiveChatView.builder,
        PostFilter.routeName: PostFilter.builder,
        MyPostView.routeName: MyPostView.builder,
        ContactUsView.routeName: ContactUsView.builder,
        // MyApp.routeName: MyApp.builder,
        UserPostView.routeName: UserPostView.builder,
        PersonalProfileComplete.routeName: PersonalProfileComplete.builder,
        OtherProfileViewStep2.routeName: OtherProfileViewStep2.builder,
        FollowerAndFollowingView.routeName: FollowerAndFollowingView.builder,
        LeaveRequestFilterView.routeName: LeaveRequestFilterView.builder,
        EmployeeUnavailabilityNewView.routeName:
            EmployeeUnavailabilityNewView.builder,
        EmployeeLeaveView.routeName: EmployeeLeaveView.builder,
        BusinessEmployeeAvailabilityView.routeName:
            BusinessEmployeeAvailabilityView.builder,
        OpenShareMediaView.routeName: OpenShareMediaView.builder,
        SendLocalShareView.routeName: SendLocalShareView.builder,
        OtherPostView.routeName: OtherPostView.builder,
        EventHistoryView.routeName: EventHistoryView.builder,
        CreateEventView.routeName: CreateEventView.builder,
        EventDetailView.routeName: EventDetailView.builder,
        EventLocationMapView.routeName: EventLocationMapView.builder,
        EventCreateCancelView.routeName: EventCreateCancelView.builder,
        GuestListView.routeName: GuestListView.builder,
        InvitePeopleView.routeName: InvitePeopleView.builder,
        EventRequestView.routeName: EventRequestView.builder,
        SelectInvitePeopleView.routeName: SelectInvitePeopleView.builder,
        EventFilterView.routeName: EventFilterView.builder,
        MyEventListView.routeName: MyEventListView.builder,
        PhotosPermissionView.routeName: PhotosPermissionView.builder,
        AccountView.routeName: AccountView.builder,
        LocationPermissionView.routeName: LocationPermissionView.builder,
        VisibilityPermissionView.routeName: VisibilityPermissionView.builder,
        ChatPermissionView.routeName: ChatPermissionView.builder,
        DesignationPermissionView.routeName: DesignationPermissionView.builder,
      };
}
