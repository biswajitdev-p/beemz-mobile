enum MessageType {
  text,
  image,
  audio,
  video,
  location,
  document,
  groupAction, // Add or Remove from group
  contact,
  voice,
  reply,
  clearChat,
  assignEmployee,
  localReactionMessage,
}

enum ReadStatus { pending, sent, deliver, read, fail, downloading }

enum GroupAction {
  createOrAdd(1),
  someOneAddMe(2),
  someOneRemoveMe(3),
  joinMember(4),
  normalMessage(5),
  updateGroupInfo(6),
  exitFromGroup(7),
  addAdmin(8),
  removeAdmin(9),
  deleteGroup(10),
  inActiveGroupBySystemAdmin(11),
  activeGroupBySystemAdmin(12);

  final int value;

  const GroupAction(this.value);
}

enum DeepLinkType {
  feed(1),
  events(2),
  chats(3);

  final int value;

  const DeepLinkType(this.value);
}

enum EmployeeDesignation {
  workingHours(1),
  distance(2),
  hoursAndDistance(3),
  always(4);

  final int value;

  const EmployeeDesignation(this.value);
}

enum EventActionStatus {
  acceptOrRejectRequest(0),
  eventAccepted(1),
  eventRejected(2),
  youRsvpMemberForEvent(3),
  youInterestedForEvent(4),
  eventCheckedIn(5);

  final int value;

  const EventActionStatus(this.value);
}

enum SocialLogin {
  google(4),
  faceBook(5),
  apple(6);

  final int value;

  const SocialLogin(this.value);
}

enum MobileType {
  secondaryMobile(1),
  alternativeMobile(2);

  final int value;

  const MobileType(this.value);
}

enum PhotoVideoPermission {
  none(-1),
  public(0),
  followList(1),
  linkList(2),
  linkAndFollowList(3);

  final int value;

  const PhotoVideoPermission(this.value);
}

enum BusinessDocsUploadStatus {
  none(-1),
  pending(0),
  accept(1),
  reject(2);

  final int value;

  const BusinessDocsUploadStatus(this.value);
}

enum DeleteStatus {
  none,
  deleteForMe,
  deleteForEveryOne,
}

enum ConvType { user, business, group }

enum BottomNav { none, home, socials, chat, events, ride }

enum NotificationType {
  TRUST_LEVEL_UPDATE("1"),
  PERSONAL_MESSAGE("2"),
  GROUP_MESSAGE("3"),
  BUSINESS_MESSAGE("4"),
  BUSINESS_REQUEST("5"),
  SINGLE_REQUEST("6"),
  SINGLE_REQUEST_REJECT("60"),
  SINGLE_REQUEST_APPROVE("61"),
  REFERENCE_REQUEST("7"),
  REFERENCE_REQUEST_REJECT("70"),
  REFERENCE_REQUEST_APPROVE("71"),
  EMPLOYEE_REQUEST("8"),
  EMPLOYEE_REQUEST_REJECT("80"),
  EMPLOYEE_REQUEST_APPROVE("81"),
  EMPLOYEE_AVAILABILITY_REQUEST("9"), // employee to business
  EMPLOYEE_AVAILABILITY_REJECT("90"), // business to employee reject
  EMPLOYEE_AVAILABILITY_APPROVE("91"), // business to employee approve
  BUSINESS_SENT_APPLIED_LEAVE("128"), // business to employee
  PARENT_VERIFICATION_REQUEST("10"),
  PARENT_VERIFICATION_REJECT("100"),
  PARENT_VERIFICATION_APPROVE("101"),
  TRACE_USER_REQUEST("11"),
  TRACE_USER_REQUEST_REJECT("110"),
  TRACE_USER_REQUEST_APPROVE("111"),
  TRACE_USER_LIVE_LOCATION("112"),
  TRACE_USER_WANT_LIVE_LOCATION("113"),
  OFFLINE_USER_LOCATION_NOTIFICATION("115"),
  ADMIN_TRACE_REJECT_REQUEST("118"),
  PERSONAL_NOTIFICATION("125"),
  GLOBAL_NOTIFICATION("126"),
  UPLOAD_POST("135"),
  LIKE_POST("136"),
  COMMENT_POST("138"),
  NEW_EVENT("137"),
  EVENT_INVITATION("127"),
  EVENT_APPROVED("131"),
  EVENT_REJECTED("132"),
  EVENT_RSVP("133"),
  EVENT_INTRESTED("134"),
  EVENT_UPDATE("139"),
  BUSINESS_EMPLOYEE_DELETE("129"),
  ADMIN_BUSINESS_REQUEST_APPROVE("123"),
  ADMIN_BUSINESS_REQUEST_REJECT("124"),
  REPLY_TO_USER_REPORT("114"),
  BUSINESS_UPDATE_REQUEST("141"),
  FOLLOW_USER("142"),
  CANCEL_EVENT("140"),
  PROXIMITY_ALERT("130"),
  PROXIMITY_ALERT_TRACK_TRACE("120");

  final String value;

  const NotificationType(this.value);
}

enum Groups { Create, Update }

enum CameraSource { photo, video }

enum EmployeeUnavailability { pending, accept, reject, cancel, none }
