import 'package:beemz/app/route_info.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/ui/splash_screen/splash_screen.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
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
import '../ui/success/profile_success_view.dart';

class AppRouteGenerator {
  final AppPref pref;

  AppRouteGenerator({required this.pref});

  Route? call(RouteSettings settings) {
   // Log.debug("${settings.name} -> ${settings.arguments}");
    var routeName = settings.name;

    var routeInfo = _routes[routeName];

   // Log.debug("routeInfo :$routeInfo");

    if (routeInfo == null) {
      final universalRouteSettings = _checkUniversalRoutes(settings.name, settings.arguments);
      if (universalRouteSettings != null) {
        "universalRouteSettings -> $universalRouteSettings".debug();
        settings = universalRouteSettings;
        routeInfo = _routes[settings.name];
      }
    }

    if (routeInfo == null) return null;

    if (!pref.isLogin && routeInfo.authRequired) {
      return _routes[LoginView.routeName]?.call(const RouteSettings(name: LoginView.routeName));
    }
    return routeInfo(settings);
  }

  RouteSettings? _checkUniversalRoutes(String? routeName, dynamic arguments) {
    if (routeName == null || routeName.isEmpty) return null;
    pref.isDeepLink = true;

    final uri = Uri.parse(routeName);
  //  Log.debug("_checkUniversalRoutes -> ${uri.path}");
    if (uri.path.contains("/socials/")) {
     // Log.debug("GetSocialsFromDeepLink");
      final urlList = uri.path.split("/socials/");
      var postId = urlList[1];

      /*return RouteSettings(
        name: MainView.routeName,
        arguments: DeepLinkData(deeplinkType: DeepLinkType.feed.value, id: postId),
      );*/
      return RouteSettings(
        name: OtherPostView.routeName,
        arguments: OtherPostArgument(postId: postId.split(":")[0], isRepost: true),
      );
    } else if (uri.path.contains("/events/")) {
      final urlList = uri.path.split("/events/");
      var eventId = urlList[1];
      return RouteSettings(
        name: EventDetailView.routeName,
        arguments: EventArgument(id: eventId.split(":")[0]),
      );
      /*return RouteSettings(
        name: MainView.routeName,
        arguments: DeepLinkData(deeplinkType: DeepLinkType.events.value, id: eventId),
      );*/
    } else {
      /*return const RouteSettings(
        name: MainView.routeName
      );*/
    }
  }

  final Map<String, RouteInfo> _routes = {
    SplashScreen.routeName: const MaterialRouteInfo(builder: SplashScreen.builder,authRequired: false),
    LoginView.routeName: const MaterialRouteInfo(builder: LoginView.builder,authRequired: false),
    ForgotPasswordView.routeName: const MaterialRouteInfo(builder: ForgotPasswordView.builder,authRequired: false),
    EmailVerifyView.routeName: const MaterialRouteInfo(builder: EmailVerifyView.builder,authRequired: false),
    NewPasswordView.routeName: const MaterialRouteInfo(builder: NewPasswordView.builder,authRequired: false),
    RegisterView.routeName: const MaterialRouteInfo(builder: RegisterView.builder,authRequired: false),
    OtpVerifyView.routeName: const MaterialRouteInfo(builder: OtpVerifyView.builder,authRequired: false),
    IntroScreen.routeName: const MaterialRouteInfo(builder: IntroScreen.builder,authRequired: false),
    HomePageView.routeName: const MaterialRouteInfo(builder: HomePageView.builder),
    RegisterStepOneView.routeName: const MaterialRouteInfo(builder: RegisterStepOneView.builder),
    RegisterStepTwoView.routeName: const MaterialRouteInfo(builder: RegisterStepTwoView.builder),
    RegisterStepThreeView.routeName: const MaterialRouteInfo(builder: RegisterStepThreeView.builder),
    BusinessRegistrationStepTwo.routeName: const MaterialRouteInfo(builder: BusinessRegistrationStepTwo.builder),
    SelectContactView.routeName: const MaterialRouteInfo(builder: SelectContactView.builder),
    ProfileSuccessView.routeName: const MaterialRouteInfo(builder: ProfileSuccessView.builder),
    LinkedContactView.routeName: const MaterialRouteInfo(builder: LinkedContactView.builder),
    ProfileView.routeName: const MaterialRouteInfo(builder: ProfileView.builder),
    RegistrationIdVerificationView.routeName: const MaterialRouteInfo(builder: RegistrationIdVerificationView.builder),
    RegistrationReferencesView.routeName: const MaterialRouteInfo(builder: RegistrationReferencesView.builder),
    RecordAudio.routeName: const MaterialRouteInfo(builder: RecordAudio.builder),
    OtherView.routeName: const MaterialRouteInfo(builder: OtherView.builder),
    MyContactView.routeName: const MaterialRouteInfo(builder: MyContactView.builder),
    RequestView.routeName: const MaterialRouteInfo(builder: RequestView.builder),
    ReferenceRequestView.routeName: const MaterialRouteInfo(builder: ReferenceRequestView.builder),
    EmployeeSuggestionsView.routeName: const MaterialRouteInfo(builder: EmployeeSuggestionsView.builder),
    AddAddressView.routeName: const MaterialRouteInfo(builder: AddAddressView.builder),
    LocationView.routeName: const MaterialRouteInfo(builder: LocationView.builder),
    BusinessProfile.routeName: const MaterialRouteInfo(builder: BusinessProfile.builder),
    BusinessIdVerification.routeName: const MaterialRouteInfo(builder: BusinessIdVerification.builder),
    BusinessPermissionView.routeName: const MaterialRouteInfo(builder: BusinessPermissionView.builder),
    BusinessReferencesView.routeName: const MaterialRouteInfo(builder: BusinessReferencesView.builder),
    BusinessAdsView.routeName: const MaterialRouteInfo(builder: BusinessAdsView.builder),
    UserView.routeName: const MaterialRouteInfo(builder: UserView.builder),
    MultipleBusinessAddress.routeName: const MaterialRouteInfo(builder: MultipleBusinessAddress.builder),
    BusinessEmployeeView.routeName: const MaterialRouteInfo(builder: BusinessEmployeeView.builder),
    OtherProfileView.routeName: const MaterialRouteInfo(builder: OtherProfileView.builder),
    FilterView.routeName: const MaterialRouteInfo(builder: FilterView.builder),
    InboxListView.routeName: const MaterialRouteInfo(builder: InboxListView.builder),
    ChatSettingView.routeName: const MaterialRouteInfo(builder: ChatSettingView.builder),
    ChatView.routeName: const MaterialRouteInfo(builder: ChatView.builder),
    BusinessChatView.routeName: const MaterialRouteInfo(builder: BusinessChatView.builder),
    GroupChatView.routeName: const MaterialRouteInfo(builder: GroupChatView.builder),
    MapRouteView.routeName: const MaterialRouteInfo(builder: MapRouteView.builder),
    BusinessEmployeeListView.routeName: const MaterialRouteInfo(builder: BusinessEmployeeListView.builder),
    MyActivityView.routeName: const MaterialRouteInfo(builder: MyActivityView.builder),
    MyLocationMapView.routeName: const MaterialRouteInfo(builder: MyLocationMapView.builder),
    GroupInfoView.routeName: const MaterialRouteInfo(builder: GroupInfoView.builder),
    NewChatView.routeName: const MaterialRouteInfo(builder: NewChatView.builder),
    SelectMembersView.routeName: const MaterialRouteInfo(builder: SelectMembersView.builder),
    GroupDetailsView.routeName: const MaterialRouteInfo(builder: GroupDetailsView.builder),
    GroupMembersView.routeName: const MaterialRouteInfo(builder: GroupMembersView.builder),
    TraceRequestView.routeName: const MaterialRouteInfo(builder: TraceRequestView.builder),
    CreateReferenceView.routeName: const MaterialRouteInfo(builder: CreateReferenceView.builder),
    GroupChatDetailsView.routeName: const MaterialRouteInfo(builder: GroupChatDetailsView.builder),
    MainView.routeName: const MaterialRouteInfo(builder: MainView.builder),
    HomeAddressView.routeName: const MaterialRouteInfo(builder: HomeAddressView.builder),
    SelfieVerificationView.routeName: const MaterialRouteInfo(builder: SelfieVerificationView.builder),
    BusinessMapView.routeName: const MaterialRouteInfo(builder: BusinessMapView.builder),
    EmployeeAvailabilityView.routeName: const MaterialRouteInfo(builder: EmployeeAvailabilityView.builder),
    EmployeeRequestView.routeName: const MaterialRouteInfo(builder: EmployeeRequestView.builder),
    EmployeeContactView.routeName: const MaterialRouteInfo(builder: EmployeeContactView.builder),
    TrackHistoryView.routeName: const MaterialRouteInfo(builder: TrackHistoryView.builder),
    VersionView.routeName: const MaterialRouteInfo(builder: VersionView.builder),
    AssignBusinessEmployeeView.routeName: const MaterialRouteInfo(builder: AssignBusinessEmployeeView.builder),
    ChangeMobileEmailView.routeName: const MaterialRouteInfo(builder: ChangeMobileEmailView.builder),
    FeedView.routeName: const MaterialRouteInfo(builder: FeedView.builder),
    CommentView.routeName: const MaterialRouteInfo(builder: CommentView.builder),
    LiveView.routeName: const MaterialRouteInfo(builder: LiveView.builder),
    CreatePost.routeName: const MaterialRouteInfo(builder: CreatePost.builder),
    BulkAddressView.routeName: const MaterialRouteInfo(builder: BulkAddressView.builder),
    GlobalUserView.routeName: const MaterialRouteInfo(builder: GlobalUserView.builder),
    TrustSettingView.routeName: const MaterialRouteInfo(builder: TrustSettingView.builder),
    TrackTraceView.routeName: const MaterialRouteInfo(builder: TrackTraceView.builder),
    AppSettingsView.routeName: const MaterialRouteInfo(builder: AppSettingsView.builder),
    BusinessContactView.routeName: const MaterialRouteInfo(builder: BusinessContactView.builder),
    ParentGuardianRequestView.routeName: const MaterialRouteInfo(builder: ParentGuardianRequestView.builder),
    AllBusinessLocationMapView.routeName: const MaterialRouteInfo(builder: AllBusinessLocationMapView.builder),
    PersonalRequestView.routeName: const MaterialRouteInfo(builder: PersonalRequestView.builder),
    NotificationView.routeName: const MaterialRouteInfo(builder: NotificationView.builder),
    ReportIssueView.routeName: const MaterialRouteInfo(builder: ReportIssueView.builder),
    SendChatContactView.routeName: const MaterialRouteInfo(builder: SendChatContactView.builder),
    ShareMessageView.routeName: const MaterialRouteInfo(builder: ShareMessageView.builder),
    ArchiveChatView.routeName: const MaterialRouteInfo(builder: ArchiveChatView.builder),
    PostFilter.routeName: const MaterialRouteInfo(builder: PostFilter.builder),
    MyPostView.routeName: const MaterialRouteInfo(builder: MyPostView.builder),
    ContactUsView.routeName: const MaterialRouteInfo(builder: ContactUsView.builder),
    // MyApp.routeName: const MaterialRouteInfo(builder: MyApp.builder),
    UserPostView.routeName: const MaterialRouteInfo(builder: UserPostView.builder),
    PersonalProfileComplete.routeName: const MaterialRouteInfo(builder: PersonalProfileComplete.builder),
    OtherProfileViewStep2.routeName: const MaterialRouteInfo(builder: OtherProfileViewStep2.builder),
    FollowerAndFollowingView.routeName: const MaterialRouteInfo(builder: FollowerAndFollowingView.builder),
    LeaveRequestFilterView.routeName: const MaterialRouteInfo(builder: LeaveRequestFilterView.builder),
    EmployeeUnavailabilityNewView.routeName: const MaterialRouteInfo(builder: EmployeeUnavailabilityNewView.builder),
    EmployeeLeaveView.routeName: const MaterialRouteInfo(builder: EmployeeLeaveView.builder),
    BusinessEmployeeAvailabilityView.routeName: const MaterialRouteInfo(builder: BusinessEmployeeAvailabilityView.builder),
    OpenShareMediaView.routeName: const MaterialRouteInfo(builder: OpenShareMediaView.builder),
    SendLocalShareView.routeName: const MaterialRouteInfo(builder: SendLocalShareView.builder),
    OtherPostView.routeName: const MaterialRouteInfo(builder: OtherPostView.builder),
    EventHistoryView.routeName: const MaterialRouteInfo(builder: EventHistoryView.builder),
    CreateEventView.routeName: const MaterialRouteInfo(builder: CreateEventView.builder),
    EventDetailView.routeName: const MaterialRouteInfo(builder: EventDetailView.builder),
    EventLocationMapView.routeName: const MaterialRouteInfo(builder: EventLocationMapView.builder),
    EventCreateCancelView.routeName: const MaterialRouteInfo(builder: EventCreateCancelView.builder),
    GuestListView.routeName: const MaterialRouteInfo(builder: GuestListView.builder),
    InvitePeopleView.routeName: const MaterialRouteInfo(builder: InvitePeopleView.builder),
    EventRequestView.routeName: const MaterialRouteInfo(builder: EventRequestView.builder),
    SelectInvitePeopleView.routeName: const MaterialRouteInfo(builder: SelectInvitePeopleView.builder),
    EventFilterView.routeName: const MaterialRouteInfo(builder: EventFilterView.builder),
    MyEventListView.routeName: const MaterialRouteInfo(builder: MyEventListView.builder),
    PhotosPermissionView.routeName: const MaterialRouteInfo(builder: PhotosPermissionView.builder),
    AccountView.routeName: const MaterialRouteInfo(builder: AccountView.builder),
    LocationPermissionView.routeName: const MaterialRouteInfo(builder: LocationPermissionView.builder),
    VisibilityPermissionView.routeName: const MaterialRouteInfo(builder: VisibilityPermissionView.builder),
    ChatPermissionView.routeName: const MaterialRouteInfo(builder: ChatPermissionView.builder),
    DesignationPermissionView.routeName: const MaterialRouteInfo(builder: DesignationPermissionView.builder),
  };
}
