// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class Messages extends Table with TableInfo<Messages, Message> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Messages(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'PRIMARY KEY NOT NULL');
  static const VerificationMeta _mIdMeta = const VerificationMeta('mId');
  late final GeneratedColumn<String> mId = GeneratedColumn<String>(
      'mId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _messageIdMeta =
      const VerificationMeta('messageId');
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
      'messageId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _messageMeta =
      const VerificationMeta('message');
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
      'message', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _senderIdMeta =
      const VerificationMeta('senderId');
  late final GeneratedColumn<String> senderId = GeneratedColumn<String>(
      'senderId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _receiverIdMeta =
      const VerificationMeta('receiverId');
  late final GeneratedColumn<String> receiverId = GeneratedColumn<String>(
      'receiverId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _businessUserIdMeta =
      const VerificationMeta('businessUserId');
  late final GeneratedColumn<String> businessUserId = GeneratedColumn<String>(
      'businessUserId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _businessChatCategoryIdMeta =
      const VerificationMeta('businessChatCategoryId');
  late final GeneratedColumn<String> businessChatCategoryId =
      GeneratedColumn<String>('businessChatCategoryId', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          $customConstraints: '');
  static const VerificationMeta _businessIdMeta =
      const VerificationMeta('businessId');
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
      'businessId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _groupIdMeta =
      const VerificationMeta('groupId');
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
      'groupId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  late final GeneratedColumn<String> chatId = GeneratedColumn<String>(
      'chatId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _msgTypeMeta =
      const VerificationMeta('msgType');
  late final GeneratedColumn<int> msgType = GeneratedColumn<int>(
      'msgType', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _convTypeMeta =
      const VerificationMeta('convType');
  late final GeneratedColumn<int> convType = GeneratedColumn<int>(
      'convType', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _readStatusMeta =
      const VerificationMeta('readStatus');
  late final GeneratedColumn<int> readStatus = GeneratedColumn<int>(
      'readStatus', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _deletedStatusMeta =
      const VerificationMeta('deletedStatus');
  late final GeneratedColumn<int> deletedStatus = GeneratedColumn<int>(
      'deletedStatus', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _isSelectedMeta =
      const VerificationMeta('isSelected');
  late final GeneratedColumn<int> isSelected = GeneratedColumn<int>(
      'isSelected', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _isEditedMeta =
      const VerificationMeta('isEdited');
  late final GeneratedColumnWithTypeConverter<bool?, int> isEdited =
      GeneratedColumn<int>('isEdited', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<bool?>(Messages.$converterisEdited);
  static const VerificationMeta _geoTagMeta = const VerificationMeta('geoTag');
  late final GeneratedColumnWithTypeConverter<GeoTag?, String> geoTag =
      GeneratedColumn<String>('geoTag', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<GeoTag?>(Messages.$convertergeoTag);
  static const VerificationMeta _replyMessageMeta =
      const VerificationMeta('replyMessage');
  late final GeneratedColumnWithTypeConverter<ReplyData?, String> replyMessage =
      GeneratedColumn<String>('replyMessage', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<ReplyData?>(Messages.$converterreplyMessage);
  static const VerificationMeta _isForwardedMeta =
      const VerificationMeta('isForwarded');
  late final GeneratedColumnWithTypeConverter<bool?, int> isForwarded =
      GeneratedColumn<int>('isForwarded', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<bool?>(Messages.$converterisForwarded);
  static const VerificationMeta _createdDateMeta =
      const VerificationMeta('createdDate');
  late final GeneratedColumnWithTypeConverter<DateTime?, int> createdDate =
      GeneratedColumn<int>('createdDate', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<DateTime?>(Messages.$convertercreatedDate);
  static const VerificationMeta _updatedDateMeta =
      const VerificationMeta('updatedDate');
  late final GeneratedColumnWithTypeConverter<DateTime?, int> updatedDate =
      GeneratedColumn<int>('updatedDate', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<DateTime?>(Messages.$converterupdatedDate);
  static const VerificationMeta _readDetailsMeta =
      const VerificationMeta('readDetails');
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String>
      readDetails = GeneratedColumn<String>('readDetails', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<Map<String, dynamic>?>(
              Messages.$converterreadDetailsn);
  static const VerificationMeta _deliveryDetailsMeta =
      const VerificationMeta('deliveryDetails');
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String>
      deliveryDetails = GeneratedColumn<String>(
              'deliveryDetails', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<Map<String, dynamic>?>(
              Messages.$converterdeliveryDetailsn);
  static const VerificationMeta _mentionedUserMeta =
      const VerificationMeta('mentionedUser');
  late final GeneratedColumnWithTypeConverter<List<dynamic>?, String>
      mentionedUser = GeneratedColumn<String>(
              'mentionedUser', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<List<dynamic>?>(Messages.$convertermentionedUser);
  static const VerificationMeta _reactionMeta =
      const VerificationMeta('reaction');
  late final GeneratedColumnWithTypeConverter<List<ReactionData>?, String>
      reaction = GeneratedColumn<String>('reaction', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<List<ReactionData>?>(Messages.$converterreaction);
  static const VerificationMeta _userNameMeta =
      const VerificationMeta('userName');
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
      'userName', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _userPhotoMeta =
      const VerificationMeta('userPhoto');
  late final GeneratedColumn<String> userPhoto = GeneratedColumn<String>(
      'userPhoto', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _fromCustomerMeta =
      const VerificationMeta('fromCustomer');
  late final GeneratedColumnWithTypeConverter<bool?, int> fromCustomer =
      GeneratedColumn<int>('fromCustomer', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<bool?>(Messages.$converterfromCustomer);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        mId,
        messageId,
        message,
        senderId,
        receiverId,
        businessUserId,
        businessChatCategoryId,
        businessId,
        groupId,
        chatId,
        msgType,
        convType,
        readStatus,
        deletedStatus,
        isSelected,
        isEdited,
        geoTag,
        replyMessage,
        isForwarded,
        createdDate,
        updatedDate,
        readDetails,
        deliveryDetails,
        mentionedUser,
        reaction,
        userName,
        userPhoto,
        fromCustomer
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages';
  @override
  VerificationContext validateIntegrity(Insertable<Message> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mId')) {
      context.handle(
          _mIdMeta, mId.isAcceptableOrUnknown(data['mId']!, _mIdMeta));
    }
    if (data.containsKey('messageId')) {
      context.handle(_messageIdMeta,
          messageId.isAcceptableOrUnknown(data['messageId']!, _messageIdMeta));
    }
    if (data.containsKey('message')) {
      context.handle(_messageMeta,
          message.isAcceptableOrUnknown(data['message']!, _messageMeta));
    }
    if (data.containsKey('senderId')) {
      context.handle(_senderIdMeta,
          senderId.isAcceptableOrUnknown(data['senderId']!, _senderIdMeta));
    }
    if (data.containsKey('receiverId')) {
      context.handle(
          _receiverIdMeta,
          receiverId.isAcceptableOrUnknown(
              data['receiverId']!, _receiverIdMeta));
    }
    if (data.containsKey('businessUserId')) {
      context.handle(
          _businessUserIdMeta,
          businessUserId.isAcceptableOrUnknown(
              data['businessUserId']!, _businessUserIdMeta));
    }
    if (data.containsKey('businessChatCategoryId')) {
      context.handle(
          _businessChatCategoryIdMeta,
          businessChatCategoryId.isAcceptableOrUnknown(
              data['businessChatCategoryId']!, _businessChatCategoryIdMeta));
    }
    if (data.containsKey('businessId')) {
      context.handle(
          _businessIdMeta,
          businessId.isAcceptableOrUnknown(
              data['businessId']!, _businessIdMeta));
    }
    if (data.containsKey('groupId')) {
      context.handle(_groupIdMeta,
          groupId.isAcceptableOrUnknown(data['groupId']!, _groupIdMeta));
    }
    if (data.containsKey('chatId')) {
      context.handle(_chatIdMeta,
          chatId.isAcceptableOrUnknown(data['chatId']!, _chatIdMeta));
    }
    if (data.containsKey('msgType')) {
      context.handle(_msgTypeMeta,
          msgType.isAcceptableOrUnknown(data['msgType']!, _msgTypeMeta));
    }
    if (data.containsKey('convType')) {
      context.handle(_convTypeMeta,
          convType.isAcceptableOrUnknown(data['convType']!, _convTypeMeta));
    }
    if (data.containsKey('readStatus')) {
      context.handle(
          _readStatusMeta,
          readStatus.isAcceptableOrUnknown(
              data['readStatus']!, _readStatusMeta));
    }
    if (data.containsKey('deletedStatus')) {
      context.handle(
          _deletedStatusMeta,
          deletedStatus.isAcceptableOrUnknown(
              data['deletedStatus']!, _deletedStatusMeta));
    }
    if (data.containsKey('isSelected')) {
      context.handle(
          _isSelectedMeta,
          isSelected.isAcceptableOrUnknown(
              data['isSelected']!, _isSelectedMeta));
    }
    context.handle(_isEditedMeta, const VerificationResult.success());
    context.handle(_geoTagMeta, const VerificationResult.success());
    context.handle(_replyMessageMeta, const VerificationResult.success());
    context.handle(_isForwardedMeta, const VerificationResult.success());
    context.handle(_createdDateMeta, const VerificationResult.success());
    context.handle(_updatedDateMeta, const VerificationResult.success());
    context.handle(_readDetailsMeta, const VerificationResult.success());
    context.handle(_deliveryDetailsMeta, const VerificationResult.success());
    context.handle(_mentionedUserMeta, const VerificationResult.success());
    context.handle(_reactionMeta, const VerificationResult.success());
    if (data.containsKey('userName')) {
      context.handle(_userNameMeta,
          userName.isAcceptableOrUnknown(data['userName']!, _userNameMeta));
    }
    if (data.containsKey('userPhoto')) {
      context.handle(_userPhotoMeta,
          userPhoto.isAcceptableOrUnknown(data['userPhoto']!, _userPhotoMeta));
    }
    context.handle(_fromCustomerMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Message map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Message(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      mId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mId']),
      messageId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}messageId']),
      message: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message']),
      senderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}senderId']),
      receiverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}receiverId']),
      businessUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}businessUserId']),
      businessChatCategoryId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}businessChatCategoryId']),
      businessId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}businessId']),
      groupId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}groupId']),
      chatId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}chatId']),
      msgType: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}msgType']),
      convType: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}convType']),
      readStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}readStatus']),
      deletedStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deletedStatus']),
      isSelected: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}isSelected']),
      isEdited: Messages.$converterisEdited.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}isEdited'])),
      geoTag: Messages.$convertergeoTag.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}geoTag'])),
      replyMessage: Messages.$converterreplyMessage.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}replyMessage'])),
      isForwarded: Messages.$converterisForwarded.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}isForwarded'])),
      createdDate: Messages.$convertercreatedDate.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}createdDate'])),
      updatedDate: Messages.$converterupdatedDate.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updatedDate'])),
      readDetails: Messages.$converterreadDetailsn.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}readDetails'])),
      deliveryDetails: Messages.$converterdeliveryDetailsn.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}deliveryDetails'])),
      mentionedUser: Messages.$convertermentionedUser.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mentionedUser'])),
      reaction: Messages.$converterreaction.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reaction'])),
      userName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}userName']),
      userPhoto: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}userPhoto']),
      fromCustomer: Messages.$converterfromCustomer.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fromCustomer'])),
    );
  }

  @override
  Messages createAlias(String alias) {
    return Messages(attachedDatabase, alias);
  }

  static TypeConverter<bool?, int?> $converterisEdited = BooleanConverter();
  static TypeConverter<GeoTag?, String?> $convertergeoTag = GeoTagConverter();
  static TypeConverter<ReplyData?, String?> $converterreplyMessage =
      ReplyDataConverter();
  static TypeConverter<bool?, int?> $converterisForwarded = BooleanConverter();
  static TypeConverter<DateTime?, int?> $convertercreatedDate =
      DateTimeConverter();
  static TypeConverter<DateTime?, int?> $converterupdatedDate =
      DateTimeConverter();
  static TypeConverter<Map<String, dynamic>, String> $converterreadDetails =
      StringMapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $converterreadDetailsn =
      NullAwareTypeConverter.wrap($converterreadDetails);
  static TypeConverter<Map<String, dynamic>, String> $converterdeliveryDetails =
      StringMapConverter();
  static TypeConverter<Map<String, dynamic>?, String?>
      $converterdeliveryDetailsn =
      NullAwareTypeConverter.wrap($converterdeliveryDetails);
  static TypeConverter<List<dynamic>?, String?> $convertermentionedUser =
      MentionedDataConverter();
  static TypeConverter<List<ReactionData>?, String?> $converterreaction =
      ReactionListConverter();
  static TypeConverter<bool?, int?> $converterfromCustomer = BooleanConverter();
  @override
  bool get dontWriteConstraints => true;
}

class Message extends DataClass implements Insertable<Message> {
  final String id;
  final String? mId;
  final String? messageId;
  final String? message;
  final String? senderId;
  final String? receiverId;
  final String? businessUserId;
  final String? businessChatCategoryId;
  final String? businessId;
  final String? groupId;
  final String? chatId;
  final int? msgType;
  final int? convType;
  final int? readStatus;
  final int? deletedStatus;
  final int? isSelected;
  final bool? isEdited;
  final GeoTag? geoTag;
  final ReplyData? replyMessage;
  final bool? isForwarded;
  final DateTime? createdDate;
  final DateTime? updatedDate;
  final Map<String, dynamic>? readDetails;
  final Map<String, dynamic>? deliveryDetails;
  final List<dynamic>? mentionedUser;
  final List<ReactionData>? reaction;
  final String? userName;
  final String? userPhoto;
  final bool? fromCustomer;
  const Message(
      {required this.id,
      this.mId,
      this.messageId,
      this.message,
      this.senderId,
      this.receiverId,
      this.businessUserId,
      this.businessChatCategoryId,
      this.businessId,
      this.groupId,
      this.chatId,
      this.msgType,
      this.convType,
      this.readStatus,
      this.deletedStatus,
      this.isSelected,
      this.isEdited,
      this.geoTag,
      this.replyMessage,
      this.isForwarded,
      this.createdDate,
      this.updatedDate,
      this.readDetails,
      this.deliveryDetails,
      this.mentionedUser,
      this.reaction,
      this.userName,
      this.userPhoto,
      this.fromCustomer});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || mId != null) {
      map['mId'] = Variable<String>(mId);
    }
    if (!nullToAbsent || messageId != null) {
      map['messageId'] = Variable<String>(messageId);
    }
    if (!nullToAbsent || message != null) {
      map['message'] = Variable<String>(message);
    }
    if (!nullToAbsent || senderId != null) {
      map['senderId'] = Variable<String>(senderId);
    }
    if (!nullToAbsent || receiverId != null) {
      map['receiverId'] = Variable<String>(receiverId);
    }
    if (!nullToAbsent || businessUserId != null) {
      map['businessUserId'] = Variable<String>(businessUserId);
    }
    if (!nullToAbsent || businessChatCategoryId != null) {
      map['businessChatCategoryId'] = Variable<String>(businessChatCategoryId);
    }
    if (!nullToAbsent || businessId != null) {
      map['businessId'] = Variable<String>(businessId);
    }
    if (!nullToAbsent || groupId != null) {
      map['groupId'] = Variable<String>(groupId);
    }
    if (!nullToAbsent || chatId != null) {
      map['chatId'] = Variable<String>(chatId);
    }
    if (!nullToAbsent || msgType != null) {
      map['msgType'] = Variable<int>(msgType);
    }
    if (!nullToAbsent || convType != null) {
      map['convType'] = Variable<int>(convType);
    }
    if (!nullToAbsent || readStatus != null) {
      map['readStatus'] = Variable<int>(readStatus);
    }
    if (!nullToAbsent || deletedStatus != null) {
      map['deletedStatus'] = Variable<int>(deletedStatus);
    }
    if (!nullToAbsent || isSelected != null) {
      map['isSelected'] = Variable<int>(isSelected);
    }
    if (!nullToAbsent || isEdited != null) {
      map['isEdited'] =
          Variable<int>(Messages.$converterisEdited.toSql(isEdited));
    }
    if (!nullToAbsent || geoTag != null) {
      map['geoTag'] = Variable<String>(Messages.$convertergeoTag.toSql(geoTag));
    }
    if (!nullToAbsent || replyMessage != null) {
      map['replyMessage'] =
          Variable<String>(Messages.$converterreplyMessage.toSql(replyMessage));
    }
    if (!nullToAbsent || isForwarded != null) {
      map['isForwarded'] =
          Variable<int>(Messages.$converterisForwarded.toSql(isForwarded));
    }
    if (!nullToAbsent || createdDate != null) {
      map['createdDate'] =
          Variable<int>(Messages.$convertercreatedDate.toSql(createdDate));
    }
    if (!nullToAbsent || updatedDate != null) {
      map['updatedDate'] =
          Variable<int>(Messages.$converterupdatedDate.toSql(updatedDate));
    }
    if (!nullToAbsent || readDetails != null) {
      map['readDetails'] =
          Variable<String>(Messages.$converterreadDetailsn.toSql(readDetails));
    }
    if (!nullToAbsent || deliveryDetails != null) {
      map['deliveryDetails'] = Variable<String>(
          Messages.$converterdeliveryDetailsn.toSql(deliveryDetails));
    }
    if (!nullToAbsent || mentionedUser != null) {
      map['mentionedUser'] = Variable<String>(
          Messages.$convertermentionedUser.toSql(mentionedUser));
    }
    if (!nullToAbsent || reaction != null) {
      map['reaction'] =
          Variable<String>(Messages.$converterreaction.toSql(reaction));
    }
    if (!nullToAbsent || userName != null) {
      map['userName'] = Variable<String>(userName);
    }
    if (!nullToAbsent || userPhoto != null) {
      map['userPhoto'] = Variable<String>(userPhoto);
    }
    if (!nullToAbsent || fromCustomer != null) {
      map['fromCustomer'] =
          Variable<int>(Messages.$converterfromCustomer.toSql(fromCustomer));
    }
    return map;
  }

  MessagesCompanion toCompanion(bool nullToAbsent) {
    return MessagesCompanion(
      id: Value(id),
      mId: mId == null && nullToAbsent ? const Value.absent() : Value(mId),
      messageId: messageId == null && nullToAbsent
          ? const Value.absent()
          : Value(messageId),
      message: message == null && nullToAbsent
          ? const Value.absent()
          : Value(message),
      senderId: senderId == null && nullToAbsent
          ? const Value.absent()
          : Value(senderId),
      receiverId: receiverId == null && nullToAbsent
          ? const Value.absent()
          : Value(receiverId),
      businessUserId: businessUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(businessUserId),
      businessChatCategoryId: businessChatCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(businessChatCategoryId),
      businessId: businessId == null && nullToAbsent
          ? const Value.absent()
          : Value(businessId),
      groupId: groupId == null && nullToAbsent
          ? const Value.absent()
          : Value(groupId),
      chatId:
          chatId == null && nullToAbsent ? const Value.absent() : Value(chatId),
      msgType: msgType == null && nullToAbsent
          ? const Value.absent()
          : Value(msgType),
      convType: convType == null && nullToAbsent
          ? const Value.absent()
          : Value(convType),
      readStatus: readStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(readStatus),
      deletedStatus: deletedStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedStatus),
      isSelected: isSelected == null && nullToAbsent
          ? const Value.absent()
          : Value(isSelected),
      isEdited: isEdited == null && nullToAbsent
          ? const Value.absent()
          : Value(isEdited),
      geoTag:
          geoTag == null && nullToAbsent ? const Value.absent() : Value(geoTag),
      replyMessage: replyMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(replyMessage),
      isForwarded: isForwarded == null && nullToAbsent
          ? const Value.absent()
          : Value(isForwarded),
      createdDate: createdDate == null && nullToAbsent
          ? const Value.absent()
          : Value(createdDate),
      updatedDate: updatedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedDate),
      readDetails: readDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(readDetails),
      deliveryDetails: deliveryDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryDetails),
      mentionedUser: mentionedUser == null && nullToAbsent
          ? const Value.absent()
          : Value(mentionedUser),
      reaction: reaction == null && nullToAbsent
          ? const Value.absent()
          : Value(reaction),
      userName: userName == null && nullToAbsent
          ? const Value.absent()
          : Value(userName),
      userPhoto: userPhoto == null && nullToAbsent
          ? const Value.absent()
          : Value(userPhoto),
      fromCustomer: fromCustomer == null && nullToAbsent
          ? const Value.absent()
          : Value(fromCustomer),
    );
  }

  factory Message.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Message(
      id: serializer.fromJson<String>(json['id']),
      mId: serializer.fromJson<String?>(json['mId']),
      messageId: serializer.fromJson<String?>(json['messageId']),
      message: serializer.fromJson<String?>(json['message']),
      senderId: serializer.fromJson<String?>(json['senderId']),
      receiverId: serializer.fromJson<String?>(json['receiverId']),
      businessUserId: serializer.fromJson<String?>(json['businessUserId']),
      businessChatCategoryId:
          serializer.fromJson<String?>(json['businessChatCategoryId']),
      businessId: serializer.fromJson<String?>(json['businessId']),
      groupId: serializer.fromJson<String?>(json['groupId']),
      chatId: serializer.fromJson<String?>(json['chatId']),
      msgType: serializer.fromJson<int?>(json['msgType']),
      convType: serializer.fromJson<int?>(json['convType']),
      readStatus: serializer.fromJson<int?>(json['readStatus']),
      deletedStatus: serializer.fromJson<int?>(json['deletedStatus']),
      isSelected: serializer.fromJson<int?>(json['isSelected']),
      isEdited: serializer.fromJson<bool?>(json['isEdited']),
      geoTag: serializer.fromJson<GeoTag?>(json['geoTag']),
      replyMessage: serializer.fromJson<ReplyData?>(json['replyMessage']),
      isForwarded: serializer.fromJson<bool?>(json['isForwarded']),
      createdDate: serializer.fromJson<DateTime?>(json['createdDate']),
      updatedDate: serializer.fromJson<DateTime?>(json['updatedDate']),
      readDetails:
          serializer.fromJson<Map<String, dynamic>?>(json['readDetails']),
      deliveryDetails:
          serializer.fromJson<Map<String, dynamic>?>(json['deliveryDetails']),
      mentionedUser: serializer.fromJson<List<dynamic>?>(json['mentionedUser']),
      reaction: serializer.fromJson<List<ReactionData>?>(json['reaction']),
      userName: serializer.fromJson<String?>(json['userName']),
      userPhoto: serializer.fromJson<String?>(json['userPhoto']),
      fromCustomer: serializer.fromJson<bool?>(json['fromCustomer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mId': serializer.toJson<String?>(mId),
      'messageId': serializer.toJson<String?>(messageId),
      'message': serializer.toJson<String?>(message),
      'senderId': serializer.toJson<String?>(senderId),
      'receiverId': serializer.toJson<String?>(receiverId),
      'businessUserId': serializer.toJson<String?>(businessUserId),
      'businessChatCategoryId':
          serializer.toJson<String?>(businessChatCategoryId),
      'businessId': serializer.toJson<String?>(businessId),
      'groupId': serializer.toJson<String?>(groupId),
      'chatId': serializer.toJson<String?>(chatId),
      'msgType': serializer.toJson<int?>(msgType),
      'convType': serializer.toJson<int?>(convType),
      'readStatus': serializer.toJson<int?>(readStatus),
      'deletedStatus': serializer.toJson<int?>(deletedStatus),
      'isSelected': serializer.toJson<int?>(isSelected),
      'isEdited': serializer.toJson<bool?>(isEdited),
      'geoTag': serializer.toJson<GeoTag?>(geoTag),
      'replyMessage': serializer.toJson<ReplyData?>(replyMessage),
      'isForwarded': serializer.toJson<bool?>(isForwarded),
      'createdDate': serializer.toJson<DateTime?>(createdDate),
      'updatedDate': serializer.toJson<DateTime?>(updatedDate),
      'readDetails': serializer.toJson<Map<String, dynamic>?>(readDetails),
      'deliveryDetails':
          serializer.toJson<Map<String, dynamic>?>(deliveryDetails),
      'mentionedUser': serializer.toJson<List<dynamic>?>(mentionedUser),
      'reaction': serializer.toJson<List<ReactionData>?>(reaction),
      'userName': serializer.toJson<String?>(userName),
      'userPhoto': serializer.toJson<String?>(userPhoto),
      'fromCustomer': serializer.toJson<bool?>(fromCustomer),
    };
  }

  Message copyWith(
          {String? id,
          Value<String?> mId = const Value.absent(),
          Value<String?> messageId = const Value.absent(),
          Value<String?> message = const Value.absent(),
          Value<String?> senderId = const Value.absent(),
          Value<String?> receiverId = const Value.absent(),
          Value<String?> businessUserId = const Value.absent(),
          Value<String?> businessChatCategoryId = const Value.absent(),
          Value<String?> businessId = const Value.absent(),
          Value<String?> groupId = const Value.absent(),
          Value<String?> chatId = const Value.absent(),
          Value<int?> msgType = const Value.absent(),
          Value<int?> convType = const Value.absent(),
          Value<int?> readStatus = const Value.absent(),
          Value<int?> deletedStatus = const Value.absent(),
          Value<int?> isSelected = const Value.absent(),
          Value<bool?> isEdited = const Value.absent(),
          Value<GeoTag?> geoTag = const Value.absent(),
          Value<ReplyData?> replyMessage = const Value.absent(),
          Value<bool?> isForwarded = const Value.absent(),
          Value<DateTime?> createdDate = const Value.absent(),
          Value<DateTime?> updatedDate = const Value.absent(),
          Value<Map<String, dynamic>?> readDetails = const Value.absent(),
          Value<Map<String, dynamic>?> deliveryDetails = const Value.absent(),
          Value<List<dynamic>?> mentionedUser = const Value.absent(),
          Value<List<ReactionData>?> reaction = const Value.absent(),
          Value<String?> userName = const Value.absent(),
          Value<String?> userPhoto = const Value.absent(),
          Value<bool?> fromCustomer = const Value.absent()}) =>
      Message(
        id: id ?? this.id,
        mId: mId.present ? mId.value : this.mId,
        messageId: messageId.present ? messageId.value : this.messageId,
        message: message.present ? message.value : this.message,
        senderId: senderId.present ? senderId.value : this.senderId,
        receiverId: receiverId.present ? receiverId.value : this.receiverId,
        businessUserId:
            businessUserId.present ? businessUserId.value : this.businessUserId,
        businessChatCategoryId: businessChatCategoryId.present
            ? businessChatCategoryId.value
            : this.businessChatCategoryId,
        businessId: businessId.present ? businessId.value : this.businessId,
        groupId: groupId.present ? groupId.value : this.groupId,
        chatId: chatId.present ? chatId.value : this.chatId,
        msgType: msgType.present ? msgType.value : this.msgType,
        convType: convType.present ? convType.value : this.convType,
        readStatus: readStatus.present ? readStatus.value : this.readStatus,
        deletedStatus:
            deletedStatus.present ? deletedStatus.value : this.deletedStatus,
        isSelected: isSelected.present ? isSelected.value : this.isSelected,
        isEdited: isEdited.present ? isEdited.value : this.isEdited,
        geoTag: geoTag.present ? geoTag.value : this.geoTag,
        replyMessage:
            replyMessage.present ? replyMessage.value : this.replyMessage,
        isForwarded: isForwarded.present ? isForwarded.value : this.isForwarded,
        createdDate: createdDate.present ? createdDate.value : this.createdDate,
        updatedDate: updatedDate.present ? updatedDate.value : this.updatedDate,
        readDetails: readDetails.present ? readDetails.value : this.readDetails,
        deliveryDetails: deliveryDetails.present
            ? deliveryDetails.value
            : this.deliveryDetails,
        mentionedUser:
            mentionedUser.present ? mentionedUser.value : this.mentionedUser,
        reaction: reaction.present ? reaction.value : this.reaction,
        userName: userName.present ? userName.value : this.userName,
        userPhoto: userPhoto.present ? userPhoto.value : this.userPhoto,
        fromCustomer:
            fromCustomer.present ? fromCustomer.value : this.fromCustomer,
      );
  @override
  String toString() {
    return (StringBuffer('Message(')
          ..write('id: $id, ')
          ..write('mId: $mId, ')
          ..write('messageId: $messageId, ')
          ..write('message: $message, ')
          ..write('senderId: $senderId, ')
          ..write('receiverId: $receiverId, ')
          ..write('businessUserId: $businessUserId, ')
          ..write('businessChatCategoryId: $businessChatCategoryId, ')
          ..write('businessId: $businessId, ')
          ..write('groupId: $groupId, ')
          ..write('chatId: $chatId, ')
          ..write('msgType: $msgType, ')
          ..write('convType: $convType, ')
          ..write('readStatus: $readStatus, ')
          ..write('deletedStatus: $deletedStatus, ')
          ..write('isSelected: $isSelected, ')
          ..write('isEdited: $isEdited, ')
          ..write('geoTag: $geoTag, ')
          ..write('replyMessage: $replyMessage, ')
          ..write('isForwarded: $isForwarded, ')
          ..write('createdDate: $createdDate, ')
          ..write('updatedDate: $updatedDate, ')
          ..write('readDetails: $readDetails, ')
          ..write('deliveryDetails: $deliveryDetails, ')
          ..write('mentionedUser: $mentionedUser, ')
          ..write('reaction: $reaction, ')
          ..write('userName: $userName, ')
          ..write('userPhoto: $userPhoto, ')
          ..write('fromCustomer: $fromCustomer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        mId,
        messageId,
        message,
        senderId,
        receiverId,
        businessUserId,
        businessChatCategoryId,
        businessId,
        groupId,
        chatId,
        msgType,
        convType,
        readStatus,
        deletedStatus,
        isSelected,
        isEdited,
        geoTag,
        replyMessage,
        isForwarded,
        createdDate,
        updatedDate,
        readDetails,
        deliveryDetails,
        mentionedUser,
        reaction,
        userName,
        userPhoto,
        fromCustomer
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Message &&
          other.id == this.id &&
          other.mId == this.mId &&
          other.messageId == this.messageId &&
          other.message == this.message &&
          other.senderId == this.senderId &&
          other.receiverId == this.receiverId &&
          other.businessUserId == this.businessUserId &&
          other.businessChatCategoryId == this.businessChatCategoryId &&
          other.businessId == this.businessId &&
          other.groupId == this.groupId &&
          other.chatId == this.chatId &&
          other.msgType == this.msgType &&
          other.convType == this.convType &&
          other.readStatus == this.readStatus &&
          other.deletedStatus == this.deletedStatus &&
          other.isSelected == this.isSelected &&
          other.isEdited == this.isEdited &&
          other.geoTag == this.geoTag &&
          other.replyMessage == this.replyMessage &&
          other.isForwarded == this.isForwarded &&
          other.createdDate == this.createdDate &&
          other.updatedDate == this.updatedDate &&
          other.readDetails == this.readDetails &&
          other.deliveryDetails == this.deliveryDetails &&
          other.mentionedUser == this.mentionedUser &&
          other.reaction == this.reaction &&
          other.userName == this.userName &&
          other.userPhoto == this.userPhoto &&
          other.fromCustomer == this.fromCustomer);
}

class MessagesCompanion extends UpdateCompanion<Message> {
  final Value<String> id;
  final Value<String?> mId;
  final Value<String?> messageId;
  final Value<String?> message;
  final Value<String?> senderId;
  final Value<String?> receiverId;
  final Value<String?> businessUserId;
  final Value<String?> businessChatCategoryId;
  final Value<String?> businessId;
  final Value<String?> groupId;
  final Value<String?> chatId;
  final Value<int?> msgType;
  final Value<int?> convType;
  final Value<int?> readStatus;
  final Value<int?> deletedStatus;
  final Value<int?> isSelected;
  final Value<bool?> isEdited;
  final Value<GeoTag?> geoTag;
  final Value<ReplyData?> replyMessage;
  final Value<bool?> isForwarded;
  final Value<DateTime?> createdDate;
  final Value<DateTime?> updatedDate;
  final Value<Map<String, dynamic>?> readDetails;
  final Value<Map<String, dynamic>?> deliveryDetails;
  final Value<List<dynamic>?> mentionedUser;
  final Value<List<ReactionData>?> reaction;
  final Value<String?> userName;
  final Value<String?> userPhoto;
  final Value<bool?> fromCustomer;
  final Value<int> rowid;
  const MessagesCompanion({
    this.id = const Value.absent(),
    this.mId = const Value.absent(),
    this.messageId = const Value.absent(),
    this.message = const Value.absent(),
    this.senderId = const Value.absent(),
    this.receiverId = const Value.absent(),
    this.businessUserId = const Value.absent(),
    this.businessChatCategoryId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.chatId = const Value.absent(),
    this.msgType = const Value.absent(),
    this.convType = const Value.absent(),
    this.readStatus = const Value.absent(),
    this.deletedStatus = const Value.absent(),
    this.isSelected = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.geoTag = const Value.absent(),
    this.replyMessage = const Value.absent(),
    this.isForwarded = const Value.absent(),
    this.createdDate = const Value.absent(),
    this.updatedDate = const Value.absent(),
    this.readDetails = const Value.absent(),
    this.deliveryDetails = const Value.absent(),
    this.mentionedUser = const Value.absent(),
    this.reaction = const Value.absent(),
    this.userName = const Value.absent(),
    this.userPhoto = const Value.absent(),
    this.fromCustomer = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessagesCompanion.insert({
    required String id,
    this.mId = const Value.absent(),
    this.messageId = const Value.absent(),
    this.message = const Value.absent(),
    this.senderId = const Value.absent(),
    this.receiverId = const Value.absent(),
    this.businessUserId = const Value.absent(),
    this.businessChatCategoryId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.chatId = const Value.absent(),
    this.msgType = const Value.absent(),
    this.convType = const Value.absent(),
    this.readStatus = const Value.absent(),
    this.deletedStatus = const Value.absent(),
    this.isSelected = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.geoTag = const Value.absent(),
    this.replyMessage = const Value.absent(),
    this.isForwarded = const Value.absent(),
    this.createdDate = const Value.absent(),
    this.updatedDate = const Value.absent(),
    this.readDetails = const Value.absent(),
    this.deliveryDetails = const Value.absent(),
    this.mentionedUser = const Value.absent(),
    this.reaction = const Value.absent(),
    this.userName = const Value.absent(),
    this.userPhoto = const Value.absent(),
    this.fromCustomer = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Message> custom({
    Expression<String>? id,
    Expression<String>? mId,
    Expression<String>? messageId,
    Expression<String>? message,
    Expression<String>? senderId,
    Expression<String>? receiverId,
    Expression<String>? businessUserId,
    Expression<String>? businessChatCategoryId,
    Expression<String>? businessId,
    Expression<String>? groupId,
    Expression<String>? chatId,
    Expression<int>? msgType,
    Expression<int>? convType,
    Expression<int>? readStatus,
    Expression<int>? deletedStatus,
    Expression<int>? isSelected,
    Expression<int>? isEdited,
    Expression<String>? geoTag,
    Expression<String>? replyMessage,
    Expression<int>? isForwarded,
    Expression<int>? createdDate,
    Expression<int>? updatedDate,
    Expression<String>? readDetails,
    Expression<String>? deliveryDetails,
    Expression<String>? mentionedUser,
    Expression<String>? reaction,
    Expression<String>? userName,
    Expression<String>? userPhoto,
    Expression<int>? fromCustomer,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mId != null) 'mId': mId,
      if (messageId != null) 'messageId': messageId,
      if (message != null) 'message': message,
      if (senderId != null) 'senderId': senderId,
      if (receiverId != null) 'receiverId': receiverId,
      if (businessUserId != null) 'businessUserId': businessUserId,
      if (businessChatCategoryId != null)
        'businessChatCategoryId': businessChatCategoryId,
      if (businessId != null) 'businessId': businessId,
      if (groupId != null) 'groupId': groupId,
      if (chatId != null) 'chatId': chatId,
      if (msgType != null) 'msgType': msgType,
      if (convType != null) 'convType': convType,
      if (readStatus != null) 'readStatus': readStatus,
      if (deletedStatus != null) 'deletedStatus': deletedStatus,
      if (isSelected != null) 'isSelected': isSelected,
      if (isEdited != null) 'isEdited': isEdited,
      if (geoTag != null) 'geoTag': geoTag,
      if (replyMessage != null) 'replyMessage': replyMessage,
      if (isForwarded != null) 'isForwarded': isForwarded,
      if (createdDate != null) 'createdDate': createdDate,
      if (updatedDate != null) 'updatedDate': updatedDate,
      if (readDetails != null) 'readDetails': readDetails,
      if (deliveryDetails != null) 'deliveryDetails': deliveryDetails,
      if (mentionedUser != null) 'mentionedUser': mentionedUser,
      if (reaction != null) 'reaction': reaction,
      if (userName != null) 'userName': userName,
      if (userPhoto != null) 'userPhoto': userPhoto,
      if (fromCustomer != null) 'fromCustomer': fromCustomer,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessagesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? mId,
      Value<String?>? messageId,
      Value<String?>? message,
      Value<String?>? senderId,
      Value<String?>? receiverId,
      Value<String?>? businessUserId,
      Value<String?>? businessChatCategoryId,
      Value<String?>? businessId,
      Value<String?>? groupId,
      Value<String?>? chatId,
      Value<int?>? msgType,
      Value<int?>? convType,
      Value<int?>? readStatus,
      Value<int?>? deletedStatus,
      Value<int?>? isSelected,
      Value<bool?>? isEdited,
      Value<GeoTag?>? geoTag,
      Value<ReplyData?>? replyMessage,
      Value<bool?>? isForwarded,
      Value<DateTime?>? createdDate,
      Value<DateTime?>? updatedDate,
      Value<Map<String, dynamic>?>? readDetails,
      Value<Map<String, dynamic>?>? deliveryDetails,
      Value<List<dynamic>?>? mentionedUser,
      Value<List<ReactionData>?>? reaction,
      Value<String?>? userName,
      Value<String?>? userPhoto,
      Value<bool?>? fromCustomer,
      Value<int>? rowid}) {
    return MessagesCompanion(
      id: id ?? this.id,
      mId: mId ?? this.mId,
      messageId: messageId ?? this.messageId,
      message: message ?? this.message,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      businessUserId: businessUserId ?? this.businessUserId,
      businessChatCategoryId:
          businessChatCategoryId ?? this.businessChatCategoryId,
      businessId: businessId ?? this.businessId,
      groupId: groupId ?? this.groupId,
      chatId: chatId ?? this.chatId,
      msgType: msgType ?? this.msgType,
      convType: convType ?? this.convType,
      readStatus: readStatus ?? this.readStatus,
      deletedStatus: deletedStatus ?? this.deletedStatus,
      isSelected: isSelected ?? this.isSelected,
      isEdited: isEdited ?? this.isEdited,
      geoTag: geoTag ?? this.geoTag,
      replyMessage: replyMessage ?? this.replyMessage,
      isForwarded: isForwarded ?? this.isForwarded,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      readDetails: readDetails ?? this.readDetails,
      deliveryDetails: deliveryDetails ?? this.deliveryDetails,
      mentionedUser: mentionedUser ?? this.mentionedUser,
      reaction: reaction ?? this.reaction,
      userName: userName ?? this.userName,
      userPhoto: userPhoto ?? this.userPhoto,
      fromCustomer: fromCustomer ?? this.fromCustomer,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mId.present) {
      map['mId'] = Variable<String>(mId.value);
    }
    if (messageId.present) {
      map['messageId'] = Variable<String>(messageId.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (senderId.present) {
      map['senderId'] = Variable<String>(senderId.value);
    }
    if (receiverId.present) {
      map['receiverId'] = Variable<String>(receiverId.value);
    }
    if (businessUserId.present) {
      map['businessUserId'] = Variable<String>(businessUserId.value);
    }
    if (businessChatCategoryId.present) {
      map['businessChatCategoryId'] =
          Variable<String>(businessChatCategoryId.value);
    }
    if (businessId.present) {
      map['businessId'] = Variable<String>(businessId.value);
    }
    if (groupId.present) {
      map['groupId'] = Variable<String>(groupId.value);
    }
    if (chatId.present) {
      map['chatId'] = Variable<String>(chatId.value);
    }
    if (msgType.present) {
      map['msgType'] = Variable<int>(msgType.value);
    }
    if (convType.present) {
      map['convType'] = Variable<int>(convType.value);
    }
    if (readStatus.present) {
      map['readStatus'] = Variable<int>(readStatus.value);
    }
    if (deletedStatus.present) {
      map['deletedStatus'] = Variable<int>(deletedStatus.value);
    }
    if (isSelected.present) {
      map['isSelected'] = Variable<int>(isSelected.value);
    }
    if (isEdited.present) {
      map['isEdited'] =
          Variable<int>(Messages.$converterisEdited.toSql(isEdited.value));
    }
    if (geoTag.present) {
      map['geoTag'] =
          Variable<String>(Messages.$convertergeoTag.toSql(geoTag.value));
    }
    if (replyMessage.present) {
      map['replyMessage'] = Variable<String>(
          Messages.$converterreplyMessage.toSql(replyMessage.value));
    }
    if (isForwarded.present) {
      map['isForwarded'] = Variable<int>(
          Messages.$converterisForwarded.toSql(isForwarded.value));
    }
    if (createdDate.present) {
      map['createdDate'] = Variable<int>(
          Messages.$convertercreatedDate.toSql(createdDate.value));
    }
    if (updatedDate.present) {
      map['updatedDate'] = Variable<int>(
          Messages.$converterupdatedDate.toSql(updatedDate.value));
    }
    if (readDetails.present) {
      map['readDetails'] = Variable<String>(
          Messages.$converterreadDetailsn.toSql(readDetails.value));
    }
    if (deliveryDetails.present) {
      map['deliveryDetails'] = Variable<String>(
          Messages.$converterdeliveryDetailsn.toSql(deliveryDetails.value));
    }
    if (mentionedUser.present) {
      map['mentionedUser'] = Variable<String>(
          Messages.$convertermentionedUser.toSql(mentionedUser.value));
    }
    if (reaction.present) {
      map['reaction'] =
          Variable<String>(Messages.$converterreaction.toSql(reaction.value));
    }
    if (userName.present) {
      map['userName'] = Variable<String>(userName.value);
    }
    if (userPhoto.present) {
      map['userPhoto'] = Variable<String>(userPhoto.value);
    }
    if (fromCustomer.present) {
      map['fromCustomer'] = Variable<int>(
          Messages.$converterfromCustomer.toSql(fromCustomer.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesCompanion(')
          ..write('id: $id, ')
          ..write('mId: $mId, ')
          ..write('messageId: $messageId, ')
          ..write('message: $message, ')
          ..write('senderId: $senderId, ')
          ..write('receiverId: $receiverId, ')
          ..write('businessUserId: $businessUserId, ')
          ..write('businessChatCategoryId: $businessChatCategoryId, ')
          ..write('businessId: $businessId, ')
          ..write('groupId: $groupId, ')
          ..write('chatId: $chatId, ')
          ..write('msgType: $msgType, ')
          ..write('convType: $convType, ')
          ..write('readStatus: $readStatus, ')
          ..write('deletedStatus: $deletedStatus, ')
          ..write('isSelected: $isSelected, ')
          ..write('isEdited: $isEdited, ')
          ..write('geoTag: $geoTag, ')
          ..write('replyMessage: $replyMessage, ')
          ..write('isForwarded: $isForwarded, ')
          ..write('createdDate: $createdDate, ')
          ..write('updatedDate: $updatedDate, ')
          ..write('readDetails: $readDetails, ')
          ..write('deliveryDetails: $deliveryDetails, ')
          ..write('mentionedUser: $mentionedUser, ')
          ..write('reaction: $reaction, ')
          ..write('userName: $userName, ')
          ..write('userPhoto: $userPhoto, ')
          ..write('fromCustomer: $fromCustomer, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Conversations extends Table with TableInfo<Conversations, Conversation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Conversations(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'PRIMARY KEY NOT NULL');
  static const VerificationMeta _senderIdMeta =
      const VerificationMeta('senderId');
  late final GeneratedColumn<String> senderId = GeneratedColumn<String>(
      'senderId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _receiverIdMeta =
      const VerificationMeta('receiverId');
  late final GeneratedColumn<String> receiverId = GeneratedColumn<String>(
      'receiverId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _businessIdMeta =
      const VerificationMeta('businessId');
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
      'businessId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _groupIdMeta =
      const VerificationMeta('groupId');
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
      'groupId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _businessUserIdMeta =
      const VerificationMeta('businessUserId');
  late final GeneratedColumn<String> businessUserId = GeneratedColumn<String>(
      'businessUserId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _businessAddressIdMeta =
      const VerificationMeta('businessAddressId');
  late final GeneratedColumn<String> businessAddressId =
      GeneratedColumn<String>('businessAddressId', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          $customConstraints: '');
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  late final GeneratedColumn<String> chatId = GeneratedColumn<String>(
      'chatId', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _chatCategoryMeta =
      const VerificationMeta('chatCategory');
  late final GeneratedColumn<String> chatCategory = GeneratedColumn<String>(
      'chatCategory', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _businessChatCategoryIdMeta =
      const VerificationMeta('businessChatCategoryId');
  late final GeneratedColumn<String> businessChatCategoryId =
      GeneratedColumn<String>('businessChatCategoryId', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          $customConstraints: '');
  static const VerificationMeta _clearedAtMeta =
      const VerificationMeta('clearedAt');
  late final GeneratedColumnWithTypeConverter<DateTime?, int> clearedAt =
      GeneratedColumn<int>('clearedAt', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<DateTime?>(Conversations.$converterclearedAt);
  static const VerificationMeta _pinMeta = const VerificationMeta('pin');
  late final GeneratedColumnWithTypeConverter<bool?, int> pin =
      GeneratedColumn<int>('pin', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<bool?>(Conversations.$converterpin);
  static const VerificationMeta _muteMeta = const VerificationMeta('mute');
  late final GeneratedColumnWithTypeConverter<bool?, int> mute =
      GeneratedColumn<int>('mute', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<bool?>(Conversations.$convertermute);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  late final GeneratedColumnWithTypeConverter<bool?, int> deleted =
      GeneratedColumn<int>('deleted', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<bool?>(Conversations.$converterdeleted);
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  late final GeneratedColumnWithTypeConverter<bool?, int> active =
      GeneratedColumn<int>('active', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<bool?>(Conversations.$converteractive);
  static const VerificationMeta _userMeta = const VerificationMeta('user');
  late final GeneratedColumnWithTypeConverter<ChatUser?, String> user =
      GeneratedColumn<String>('user', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<ChatUser?>(Conversations.$converteruser);
  static const VerificationMeta _employeeMeta =
      const VerificationMeta('employee');
  late final GeneratedColumnWithTypeConverter<List<ChatUser>?, String>
      employee = GeneratedColumn<String>('employee', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<List<ChatUser>?>(Conversations.$converteremployee);
  static const VerificationMeta _membersMeta =
      const VerificationMeta('members');
  late final GeneratedColumnWithTypeConverter<List<ChatUser>?, String> members =
      GeneratedColumn<String>('members', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<List<ChatUser>?>(Conversations.$convertermembers);
  static const VerificationMeta _adminsMeta = const VerificationMeta('admins');
  late final GeneratedColumnWithTypeConverter<List<ChatUser>?, String> admins =
      GeneratedColumn<String>('admins', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<List<ChatUser>?>(Conversations.$converteradmins);
  static const VerificationMeta _businessMeta =
      const VerificationMeta('business');
  late final GeneratedColumnWithTypeConverter<Business?, String> business =
      GeneratedColumn<String>('business', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<Business?>(Conversations.$converterbusiness);
  static const VerificationMeta _groupDataMeta =
      const VerificationMeta('groupData');
  late final GeneratedColumnWithTypeConverter<Group?, String> groupData =
      GeneratedColumn<String>('groupData', aliasedName, true,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<Group?>(Conversations.$convertergroupData);
  static const VerificationMeta _blockedByMeMeta =
      const VerificationMeta('blockedByMe');
  late final GeneratedColumn<int> blockedByMe = GeneratedColumn<int>(
      'blockedByMe', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
      'type', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _blockedByThemMeta =
      const VerificationMeta('blockedByThem');
  late final GeneratedColumn<int> blockedByThem = GeneratedColumn<int>(
      'blockedByThem', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _createdDateMeta =
      const VerificationMeta('createdDate');
  late final GeneratedColumnWithTypeConverter<DateTime?, int> createdDate =
      GeneratedColumn<int>('createdDate', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<DateTime?>(Conversations.$convertercreatedDate);
  static const VerificationMeta _updatedDateMeta =
      const VerificationMeta('updatedDate');
  late final GeneratedColumnWithTypeConverter<DateTime?, int> updatedDate =
      GeneratedColumn<int>('updatedDate', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: '')
          .withConverter<DateTime?>(Conversations.$converterupdatedDate);
  static const VerificationMeta _archiveMeta =
      const VerificationMeta('archive');
  late final GeneratedColumnWithTypeConverter<bool?, int> archive =
      GeneratedColumn<int>('archive', aliasedName, true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              $customConstraints: 'DEFAULT 0',
              defaultValue: const CustomExpression('0'))
          .withConverter<bool?>(Conversations.$converterarchive);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        senderId,
        receiverId,
        businessId,
        groupId,
        businessUserId,
        businessAddressId,
        chatId,
        chatCategory,
        businessChatCategoryId,
        clearedAt,
        pin,
        mute,
        deleted,
        active,
        user,
        employee,
        members,
        admins,
        business,
        groupData,
        blockedByMe,
        type,
        blockedByThem,
        createdDate,
        updatedDate,
        archive
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conversations';
  @override
  VerificationContext validateIntegrity(Insertable<Conversation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('senderId')) {
      context.handle(_senderIdMeta,
          senderId.isAcceptableOrUnknown(data['senderId']!, _senderIdMeta));
    }
    if (data.containsKey('receiverId')) {
      context.handle(
          _receiverIdMeta,
          receiverId.isAcceptableOrUnknown(
              data['receiverId']!, _receiverIdMeta));
    }
    if (data.containsKey('businessId')) {
      context.handle(
          _businessIdMeta,
          businessId.isAcceptableOrUnknown(
              data['businessId']!, _businessIdMeta));
    }
    if (data.containsKey('groupId')) {
      context.handle(_groupIdMeta,
          groupId.isAcceptableOrUnknown(data['groupId']!, _groupIdMeta));
    }
    if (data.containsKey('businessUserId')) {
      context.handle(
          _businessUserIdMeta,
          businessUserId.isAcceptableOrUnknown(
              data['businessUserId']!, _businessUserIdMeta));
    }
    if (data.containsKey('businessAddressId')) {
      context.handle(
          _businessAddressIdMeta,
          businessAddressId.isAcceptableOrUnknown(
              data['businessAddressId']!, _businessAddressIdMeta));
    }
    if (data.containsKey('chatId')) {
      context.handle(_chatIdMeta,
          chatId.isAcceptableOrUnknown(data['chatId']!, _chatIdMeta));
    }
    if (data.containsKey('chatCategory')) {
      context.handle(
          _chatCategoryMeta,
          chatCategory.isAcceptableOrUnknown(
              data['chatCategory']!, _chatCategoryMeta));
    }
    if (data.containsKey('businessChatCategoryId')) {
      context.handle(
          _businessChatCategoryIdMeta,
          businessChatCategoryId.isAcceptableOrUnknown(
              data['businessChatCategoryId']!, _businessChatCategoryIdMeta));
    }
    context.handle(_clearedAtMeta, const VerificationResult.success());
    context.handle(_pinMeta, const VerificationResult.success());
    context.handle(_muteMeta, const VerificationResult.success());
    context.handle(_deletedMeta, const VerificationResult.success());
    context.handle(_activeMeta, const VerificationResult.success());
    context.handle(_userMeta, const VerificationResult.success());
    context.handle(_employeeMeta, const VerificationResult.success());
    context.handle(_membersMeta, const VerificationResult.success());
    context.handle(_adminsMeta, const VerificationResult.success());
    context.handle(_businessMeta, const VerificationResult.success());
    context.handle(_groupDataMeta, const VerificationResult.success());
    if (data.containsKey('blockedByMe')) {
      context.handle(
          _blockedByMeMeta,
          blockedByMe.isAcceptableOrUnknown(
              data['blockedByMe']!, _blockedByMeMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    }
    if (data.containsKey('blockedByThem')) {
      context.handle(
          _blockedByThemMeta,
          blockedByThem.isAcceptableOrUnknown(
              data['blockedByThem']!, _blockedByThemMeta));
    }
    context.handle(_createdDateMeta, const VerificationResult.success());
    context.handle(_updatedDateMeta, const VerificationResult.success());
    context.handle(_archiveMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Conversation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Conversation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      senderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}senderId']),
      receiverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}receiverId']),
      businessId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}businessId']),
      groupId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}groupId']),
      businessUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}businessUserId']),
      businessAddressId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}businessAddressId']),
      chatId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}chatId']),
      chatCategory: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}chatCategory']),
      businessChatCategoryId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}businessChatCategoryId']),
      clearedAt: Conversations.$converterclearedAt.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}clearedAt'])),
      pin: Conversations.$converterpin.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pin'])),
      mute: Conversations.$convertermute.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}mute'])),
      deleted: Conversations.$converterdeleted.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted'])),
      active: Conversations.$converteractive.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}active'])),
      user: Conversations.$converteruser.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user'])),
      employee: Conversations.$converteremployee.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}employee'])),
      members: Conversations.$convertermembers.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}members'])),
      admins: Conversations.$converteradmins.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}admins'])),
      business: Conversations.$converterbusiness.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business'])),
      groupData: Conversations.$convertergroupData.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}groupData'])),
      blockedByMe: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}blockedByMe']),
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type']),
      blockedByThem: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}blockedByThem']),
      createdDate: Conversations.$convertercreatedDate.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}createdDate'])),
      updatedDate: Conversations.$converterupdatedDate.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updatedDate'])),
      archive: Conversations.$converterarchive.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}archive'])),
    );
  }

  @override
  Conversations createAlias(String alias) {
    return Conversations(attachedDatabase, alias);
  }

  static TypeConverter<DateTime?, int?> $converterclearedAt =
      DateTimeConverter();
  static TypeConverter<bool?, int?> $converterpin = BooleanConverter();
  static TypeConverter<bool?, int?> $convertermute = BooleanConverter();
  static TypeConverter<bool?, int?> $converterdeleted = BooleanConverter();
  static TypeConverter<bool?, int?> $converteractive = BooleanConverter();
  static TypeConverter<ChatUser?, String?> $converteruser = ChatUserConverter();
  static TypeConverter<List<ChatUser>?, String?> $converteremployee =
      ChatEmployeeConverter();
  static TypeConverter<List<ChatUser>?, String?> $convertermembers =
      ChatEmployeeConverter();
  static TypeConverter<List<ChatUser>?, String?> $converteradmins =
      ChatEmployeeConverter();
  static TypeConverter<Business?, String?> $converterbusiness =
      BusinessConverter();
  static TypeConverter<Group?, String?> $convertergroupData = GroupConverter();
  static TypeConverter<DateTime?, int?> $convertercreatedDate =
      DateTimeConverter();
  static TypeConverter<DateTime?, int?> $converterupdatedDate =
      DateTimeConverter();
  static TypeConverter<bool?, int?> $converterarchive = BooleanConverter();
  @override
  bool get dontWriteConstraints => true;
}

class Conversation extends DataClass implements Insertable<Conversation> {
  final String id;
  final String? senderId;
  final String? receiverId;
  final String? businessId;
  final String? groupId;
  final String? businessUserId;
  final String? businessAddressId;
  final String? chatId;
  final String? chatCategory;
  final String? businessChatCategoryId;
  final DateTime? clearedAt;
  final bool? pin;
  final bool? mute;
  final bool? deleted;
  final bool? active;
  final ChatUser? user;
  final List<ChatUser>? employee;
  final List<ChatUser>? members;
  final List<ChatUser>? admins;
  final Business? business;
  final Group? groupData;
  final int? blockedByMe;
  final int? type;
  final int? blockedByThem;
  final DateTime? createdDate;
  final DateTime? updatedDate;
  final bool? archive;
  const Conversation(
      {required this.id,
      this.senderId,
      this.receiverId,
      this.businessId,
      this.groupId,
      this.businessUserId,
      this.businessAddressId,
      this.chatId,
      this.chatCategory,
      this.businessChatCategoryId,
      this.clearedAt,
      this.pin,
      this.mute,
      this.deleted,
      this.active,
      this.user,
      this.employee,
      this.members,
      this.admins,
      this.business,
      this.groupData,
      this.blockedByMe,
      this.type,
      this.blockedByThem,
      this.createdDate,
      this.updatedDate,
      this.archive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || senderId != null) {
      map['senderId'] = Variable<String>(senderId);
    }
    if (!nullToAbsent || receiverId != null) {
      map['receiverId'] = Variable<String>(receiverId);
    }
    if (!nullToAbsent || businessId != null) {
      map['businessId'] = Variable<String>(businessId);
    }
    if (!nullToAbsent || groupId != null) {
      map['groupId'] = Variable<String>(groupId);
    }
    if (!nullToAbsent || businessUserId != null) {
      map['businessUserId'] = Variable<String>(businessUserId);
    }
    if (!nullToAbsent || businessAddressId != null) {
      map['businessAddressId'] = Variable<String>(businessAddressId);
    }
    if (!nullToAbsent || chatId != null) {
      map['chatId'] = Variable<String>(chatId);
    }
    if (!nullToAbsent || chatCategory != null) {
      map['chatCategory'] = Variable<String>(chatCategory);
    }
    if (!nullToAbsent || businessChatCategoryId != null) {
      map['businessChatCategoryId'] = Variable<String>(businessChatCategoryId);
    }
    if (!nullToAbsent || clearedAt != null) {
      map['clearedAt'] =
          Variable<int>(Conversations.$converterclearedAt.toSql(clearedAt));
    }
    if (!nullToAbsent || pin != null) {
      map['pin'] = Variable<int>(Conversations.$converterpin.toSql(pin));
    }
    if (!nullToAbsent || mute != null) {
      map['mute'] = Variable<int>(Conversations.$convertermute.toSql(mute));
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] =
          Variable<int>(Conversations.$converterdeleted.toSql(deleted));
    }
    if (!nullToAbsent || active != null) {
      map['active'] =
          Variable<int>(Conversations.$converteractive.toSql(active));
    }
    if (!nullToAbsent || user != null) {
      map['user'] = Variable<String>(Conversations.$converteruser.toSql(user));
    }
    if (!nullToAbsent || employee != null) {
      map['employee'] =
          Variable<String>(Conversations.$converteremployee.toSql(employee));
    }
    if (!nullToAbsent || members != null) {
      map['members'] =
          Variable<String>(Conversations.$convertermembers.toSql(members));
    }
    if (!nullToAbsent || admins != null) {
      map['admins'] =
          Variable<String>(Conversations.$converteradmins.toSql(admins));
    }
    if (!nullToAbsent || business != null) {
      map['business'] =
          Variable<String>(Conversations.$converterbusiness.toSql(business));
    }
    if (!nullToAbsent || groupData != null) {
      map['groupData'] =
          Variable<String>(Conversations.$convertergroupData.toSql(groupData));
    }
    if (!nullToAbsent || blockedByMe != null) {
      map['blockedByMe'] = Variable<int>(blockedByMe);
    }
    if (!nullToAbsent || type != null) {
      map['type'] = Variable<int>(type);
    }
    if (!nullToAbsent || blockedByThem != null) {
      map['blockedByThem'] = Variable<int>(blockedByThem);
    }
    if (!nullToAbsent || createdDate != null) {
      map['createdDate'] =
          Variable<int>(Conversations.$convertercreatedDate.toSql(createdDate));
    }
    if (!nullToAbsent || updatedDate != null) {
      map['updatedDate'] =
          Variable<int>(Conversations.$converterupdatedDate.toSql(updatedDate));
    }
    if (!nullToAbsent || archive != null) {
      map['archive'] =
          Variable<int>(Conversations.$converterarchive.toSql(archive));
    }
    return map;
  }

  ConversationsCompanion toCompanion(bool nullToAbsent) {
    return ConversationsCompanion(
      id: Value(id),
      senderId: senderId == null && nullToAbsent
          ? const Value.absent()
          : Value(senderId),
      receiverId: receiverId == null && nullToAbsent
          ? const Value.absent()
          : Value(receiverId),
      businessId: businessId == null && nullToAbsent
          ? const Value.absent()
          : Value(businessId),
      groupId: groupId == null && nullToAbsent
          ? const Value.absent()
          : Value(groupId),
      businessUserId: businessUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(businessUserId),
      businessAddressId: businessAddressId == null && nullToAbsent
          ? const Value.absent()
          : Value(businessAddressId),
      chatId:
          chatId == null && nullToAbsent ? const Value.absent() : Value(chatId),
      chatCategory: chatCategory == null && nullToAbsent
          ? const Value.absent()
          : Value(chatCategory),
      businessChatCategoryId: businessChatCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(businessChatCategoryId),
      clearedAt: clearedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(clearedAt),
      pin: pin == null && nullToAbsent ? const Value.absent() : Value(pin),
      mute: mute == null && nullToAbsent ? const Value.absent() : Value(mute),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
      active:
          active == null && nullToAbsent ? const Value.absent() : Value(active),
      user: user == null && nullToAbsent ? const Value.absent() : Value(user),
      employee: employee == null && nullToAbsent
          ? const Value.absent()
          : Value(employee),
      members: members == null && nullToAbsent
          ? const Value.absent()
          : Value(members),
      admins:
          admins == null && nullToAbsent ? const Value.absent() : Value(admins),
      business: business == null && nullToAbsent
          ? const Value.absent()
          : Value(business),
      groupData: groupData == null && nullToAbsent
          ? const Value.absent()
          : Value(groupData),
      blockedByMe: blockedByMe == null && nullToAbsent
          ? const Value.absent()
          : Value(blockedByMe),
      type: type == null && nullToAbsent ? const Value.absent() : Value(type),
      blockedByThem: blockedByThem == null && nullToAbsent
          ? const Value.absent()
          : Value(blockedByThem),
      createdDate: createdDate == null && nullToAbsent
          ? const Value.absent()
          : Value(createdDate),
      updatedDate: updatedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedDate),
      archive: archive == null && nullToAbsent
          ? const Value.absent()
          : Value(archive),
    );
  }

  factory Conversation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Conversation(
      id: serializer.fromJson<String>(json['id']),
      senderId: serializer.fromJson<String?>(json['senderId']),
      receiverId: serializer.fromJson<String?>(json['receiverId']),
      businessId: serializer.fromJson<String?>(json['businessId']),
      groupId: serializer.fromJson<String?>(json['groupId']),
      businessUserId: serializer.fromJson<String?>(json['businessUserId']),
      businessAddressId:
          serializer.fromJson<String?>(json['businessAddressId']),
      chatId: serializer.fromJson<String?>(json['chatId']),
      chatCategory: serializer.fromJson<String?>(json['chatCategory']),
      businessChatCategoryId:
          serializer.fromJson<String?>(json['businessChatCategoryId']),
      clearedAt: serializer.fromJson<DateTime?>(json['clearedAt']),
      pin: serializer.fromJson<bool?>(json['pin']),
      mute: serializer.fromJson<bool?>(json['mute']),
      deleted: serializer.fromJson<bool?>(json['deleted']),
      active: serializer.fromJson<bool?>(json['active']),
      user: serializer.fromJson<ChatUser?>(json['user']),
      employee: serializer.fromJson<List<ChatUser>?>(json['employee']),
      members: serializer.fromJson<List<ChatUser>?>(json['members']),
      admins: serializer.fromJson<List<ChatUser>?>(json['admins']),
      business: serializer.fromJson<Business?>(json['business']),
      groupData: serializer.fromJson<Group?>(json['groupData']),
      blockedByMe: serializer.fromJson<int?>(json['blockedByMe']),
      type: serializer.fromJson<int?>(json['type']),
      blockedByThem: serializer.fromJson<int?>(json['blockedByThem']),
      createdDate: serializer.fromJson<DateTime?>(json['createdDate']),
      updatedDate: serializer.fromJson<DateTime?>(json['updatedDate']),
      archive: serializer.fromJson<bool?>(json['archive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'senderId': serializer.toJson<String?>(senderId),
      'receiverId': serializer.toJson<String?>(receiverId),
      'businessId': serializer.toJson<String?>(businessId),
      'groupId': serializer.toJson<String?>(groupId),
      'businessUserId': serializer.toJson<String?>(businessUserId),
      'businessAddressId': serializer.toJson<String?>(businessAddressId),
      'chatId': serializer.toJson<String?>(chatId),
      'chatCategory': serializer.toJson<String?>(chatCategory),
      'businessChatCategoryId':
          serializer.toJson<String?>(businessChatCategoryId),
      'clearedAt': serializer.toJson<DateTime?>(clearedAt),
      'pin': serializer.toJson<bool?>(pin),
      'mute': serializer.toJson<bool?>(mute),
      'deleted': serializer.toJson<bool?>(deleted),
      'active': serializer.toJson<bool?>(active),
      'user': serializer.toJson<ChatUser?>(user),
      'employee': serializer.toJson<List<ChatUser>?>(employee),
      'members': serializer.toJson<List<ChatUser>?>(members),
      'admins': serializer.toJson<List<ChatUser>?>(admins),
      'business': serializer.toJson<Business?>(business),
      'groupData': serializer.toJson<Group?>(groupData),
      'blockedByMe': serializer.toJson<int?>(blockedByMe),
      'type': serializer.toJson<int?>(type),
      'blockedByThem': serializer.toJson<int?>(blockedByThem),
      'createdDate': serializer.toJson<DateTime?>(createdDate),
      'updatedDate': serializer.toJson<DateTime?>(updatedDate),
      'archive': serializer.toJson<bool?>(archive),
    };
  }

  Conversation copyWith(
          {String? id,
          Value<String?> senderId = const Value.absent(),
          Value<String?> receiverId = const Value.absent(),
          Value<String?> businessId = const Value.absent(),
          Value<String?> groupId = const Value.absent(),
          Value<String?> businessUserId = const Value.absent(),
          Value<String?> businessAddressId = const Value.absent(),
          Value<String?> chatId = const Value.absent(),
          Value<String?> chatCategory = const Value.absent(),
          Value<String?> businessChatCategoryId = const Value.absent(),
          Value<DateTime?> clearedAt = const Value.absent(),
          Value<bool?> pin = const Value.absent(),
          Value<bool?> mute = const Value.absent(),
          Value<bool?> deleted = const Value.absent(),
          Value<bool?> active = const Value.absent(),
          Value<ChatUser?> user = const Value.absent(),
          Value<List<ChatUser>?> employee = const Value.absent(),
          Value<List<ChatUser>?> members = const Value.absent(),
          Value<List<ChatUser>?> admins = const Value.absent(),
          Value<Business?> business = const Value.absent(),
          Value<Group?> groupData = const Value.absent(),
          Value<int?> blockedByMe = const Value.absent(),
          Value<int?> type = const Value.absent(),
          Value<int?> blockedByThem = const Value.absent(),
          Value<DateTime?> createdDate = const Value.absent(),
          Value<DateTime?> updatedDate = const Value.absent(),
          Value<bool?> archive = const Value.absent()}) =>
      Conversation(
        id: id ?? this.id,
        senderId: senderId.present ? senderId.value : this.senderId,
        receiverId: receiverId.present ? receiverId.value : this.receiverId,
        businessId: businessId.present ? businessId.value : this.businessId,
        groupId: groupId.present ? groupId.value : this.groupId,
        businessUserId:
            businessUserId.present ? businessUserId.value : this.businessUserId,
        businessAddressId: businessAddressId.present
            ? businessAddressId.value
            : this.businessAddressId,
        chatId: chatId.present ? chatId.value : this.chatId,
        chatCategory:
            chatCategory.present ? chatCategory.value : this.chatCategory,
        businessChatCategoryId: businessChatCategoryId.present
            ? businessChatCategoryId.value
            : this.businessChatCategoryId,
        clearedAt: clearedAt.present ? clearedAt.value : this.clearedAt,
        pin: pin.present ? pin.value : this.pin,
        mute: mute.present ? mute.value : this.mute,
        deleted: deleted.present ? deleted.value : this.deleted,
        active: active.present ? active.value : this.active,
        user: user.present ? user.value : this.user,
        employee: employee.present ? employee.value : this.employee,
        members: members.present ? members.value : this.members,
        admins: admins.present ? admins.value : this.admins,
        business: business.present ? business.value : this.business,
        groupData: groupData.present ? groupData.value : this.groupData,
        blockedByMe: blockedByMe.present ? blockedByMe.value : this.blockedByMe,
        type: type.present ? type.value : this.type,
        blockedByThem:
            blockedByThem.present ? blockedByThem.value : this.blockedByThem,
        createdDate: createdDate.present ? createdDate.value : this.createdDate,
        updatedDate: updatedDate.present ? updatedDate.value : this.updatedDate,
        archive: archive.present ? archive.value : this.archive,
      );
  @override
  String toString() {
    return (StringBuffer('Conversation(')
          ..write('id: $id, ')
          ..write('senderId: $senderId, ')
          ..write('receiverId: $receiverId, ')
          ..write('businessId: $businessId, ')
          ..write('groupId: $groupId, ')
          ..write('businessUserId: $businessUserId, ')
          ..write('businessAddressId: $businessAddressId, ')
          ..write('chatId: $chatId, ')
          ..write('chatCategory: $chatCategory, ')
          ..write('businessChatCategoryId: $businessChatCategoryId, ')
          ..write('clearedAt: $clearedAt, ')
          ..write('pin: $pin, ')
          ..write('mute: $mute, ')
          ..write('deleted: $deleted, ')
          ..write('active: $active, ')
          ..write('user: $user, ')
          ..write('employee: $employee, ')
          ..write('members: $members, ')
          ..write('admins: $admins, ')
          ..write('business: $business, ')
          ..write('groupData: $groupData, ')
          ..write('blockedByMe: $blockedByMe, ')
          ..write('type: $type, ')
          ..write('blockedByThem: $blockedByThem, ')
          ..write('createdDate: $createdDate, ')
          ..write('updatedDate: $updatedDate, ')
          ..write('archive: $archive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        senderId,
        receiverId,
        businessId,
        groupId,
        businessUserId,
        businessAddressId,
        chatId,
        chatCategory,
        businessChatCategoryId,
        clearedAt,
        pin,
        mute,
        deleted,
        active,
        user,
        employee,
        members,
        admins,
        business,
        groupData,
        blockedByMe,
        type,
        blockedByThem,
        createdDate,
        updatedDate,
        archive
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Conversation &&
          other.id == this.id &&
          other.senderId == this.senderId &&
          other.receiverId == this.receiverId &&
          other.businessId == this.businessId &&
          other.groupId == this.groupId &&
          other.businessUserId == this.businessUserId &&
          other.businessAddressId == this.businessAddressId &&
          other.chatId == this.chatId &&
          other.chatCategory == this.chatCategory &&
          other.businessChatCategoryId == this.businessChatCategoryId &&
          other.clearedAt == this.clearedAt &&
          other.pin == this.pin &&
          other.mute == this.mute &&
          other.deleted == this.deleted &&
          other.active == this.active &&
          other.user == this.user &&
          other.employee == this.employee &&
          other.members == this.members &&
          other.admins == this.admins &&
          other.business == this.business &&
          other.groupData == this.groupData &&
          other.blockedByMe == this.blockedByMe &&
          other.type == this.type &&
          other.blockedByThem == this.blockedByThem &&
          other.createdDate == this.createdDate &&
          other.updatedDate == this.updatedDate &&
          other.archive == this.archive);
}

class ConversationsCompanion extends UpdateCompanion<Conversation> {
  final Value<String> id;
  final Value<String?> senderId;
  final Value<String?> receiverId;
  final Value<String?> businessId;
  final Value<String?> groupId;
  final Value<String?> businessUserId;
  final Value<String?> businessAddressId;
  final Value<String?> chatId;
  final Value<String?> chatCategory;
  final Value<String?> businessChatCategoryId;
  final Value<DateTime?> clearedAt;
  final Value<bool?> pin;
  final Value<bool?> mute;
  final Value<bool?> deleted;
  final Value<bool?> active;
  final Value<ChatUser?> user;
  final Value<List<ChatUser>?> employee;
  final Value<List<ChatUser>?> members;
  final Value<List<ChatUser>?> admins;
  final Value<Business?> business;
  final Value<Group?> groupData;
  final Value<int?> blockedByMe;
  final Value<int?> type;
  final Value<int?> blockedByThem;
  final Value<DateTime?> createdDate;
  final Value<DateTime?> updatedDate;
  final Value<bool?> archive;
  final Value<int> rowid;
  const ConversationsCompanion({
    this.id = const Value.absent(),
    this.senderId = const Value.absent(),
    this.receiverId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.businessUserId = const Value.absent(),
    this.businessAddressId = const Value.absent(),
    this.chatId = const Value.absent(),
    this.chatCategory = const Value.absent(),
    this.businessChatCategoryId = const Value.absent(),
    this.clearedAt = const Value.absent(),
    this.pin = const Value.absent(),
    this.mute = const Value.absent(),
    this.deleted = const Value.absent(),
    this.active = const Value.absent(),
    this.user = const Value.absent(),
    this.employee = const Value.absent(),
    this.members = const Value.absent(),
    this.admins = const Value.absent(),
    this.business = const Value.absent(),
    this.groupData = const Value.absent(),
    this.blockedByMe = const Value.absent(),
    this.type = const Value.absent(),
    this.blockedByThem = const Value.absent(),
    this.createdDate = const Value.absent(),
    this.updatedDate = const Value.absent(),
    this.archive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConversationsCompanion.insert({
    required String id,
    this.senderId = const Value.absent(),
    this.receiverId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.businessUserId = const Value.absent(),
    this.businessAddressId = const Value.absent(),
    this.chatId = const Value.absent(),
    this.chatCategory = const Value.absent(),
    this.businessChatCategoryId = const Value.absent(),
    this.clearedAt = const Value.absent(),
    this.pin = const Value.absent(),
    this.mute = const Value.absent(),
    this.deleted = const Value.absent(),
    this.active = const Value.absent(),
    this.user = const Value.absent(),
    this.employee = const Value.absent(),
    this.members = const Value.absent(),
    this.admins = const Value.absent(),
    this.business = const Value.absent(),
    this.groupData = const Value.absent(),
    this.blockedByMe = const Value.absent(),
    this.type = const Value.absent(),
    this.blockedByThem = const Value.absent(),
    this.createdDate = const Value.absent(),
    this.updatedDate = const Value.absent(),
    this.archive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Conversation> custom({
    Expression<String>? id,
    Expression<String>? senderId,
    Expression<String>? receiverId,
    Expression<String>? businessId,
    Expression<String>? groupId,
    Expression<String>? businessUserId,
    Expression<String>? businessAddressId,
    Expression<String>? chatId,
    Expression<String>? chatCategory,
    Expression<String>? businessChatCategoryId,
    Expression<int>? clearedAt,
    Expression<int>? pin,
    Expression<int>? mute,
    Expression<int>? deleted,
    Expression<int>? active,
    Expression<String>? user,
    Expression<String>? employee,
    Expression<String>? members,
    Expression<String>? admins,
    Expression<String>? business,
    Expression<String>? groupData,
    Expression<int>? blockedByMe,
    Expression<int>? type,
    Expression<int>? blockedByThem,
    Expression<int>? createdDate,
    Expression<int>? updatedDate,
    Expression<int>? archive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (senderId != null) 'senderId': senderId,
      if (receiverId != null) 'receiverId': receiverId,
      if (businessId != null) 'businessId': businessId,
      if (groupId != null) 'groupId': groupId,
      if (businessUserId != null) 'businessUserId': businessUserId,
      if (businessAddressId != null) 'businessAddressId': businessAddressId,
      if (chatId != null) 'chatId': chatId,
      if (chatCategory != null) 'chatCategory': chatCategory,
      if (businessChatCategoryId != null)
        'businessChatCategoryId': businessChatCategoryId,
      if (clearedAt != null) 'clearedAt': clearedAt,
      if (pin != null) 'pin': pin,
      if (mute != null) 'mute': mute,
      if (deleted != null) 'deleted': deleted,
      if (active != null) 'active': active,
      if (user != null) 'user': user,
      if (employee != null) 'employee': employee,
      if (members != null) 'members': members,
      if (admins != null) 'admins': admins,
      if (business != null) 'business': business,
      if (groupData != null) 'groupData': groupData,
      if (blockedByMe != null) 'blockedByMe': blockedByMe,
      if (type != null) 'type': type,
      if (blockedByThem != null) 'blockedByThem': blockedByThem,
      if (createdDate != null) 'createdDate': createdDate,
      if (updatedDate != null) 'updatedDate': updatedDate,
      if (archive != null) 'archive': archive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConversationsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? senderId,
      Value<String?>? receiverId,
      Value<String?>? businessId,
      Value<String?>? groupId,
      Value<String?>? businessUserId,
      Value<String?>? businessAddressId,
      Value<String?>? chatId,
      Value<String?>? chatCategory,
      Value<String?>? businessChatCategoryId,
      Value<DateTime?>? clearedAt,
      Value<bool?>? pin,
      Value<bool?>? mute,
      Value<bool?>? deleted,
      Value<bool?>? active,
      Value<ChatUser?>? user,
      Value<List<ChatUser>?>? employee,
      Value<List<ChatUser>?>? members,
      Value<List<ChatUser>?>? admins,
      Value<Business?>? business,
      Value<Group?>? groupData,
      Value<int?>? blockedByMe,
      Value<int?>? type,
      Value<int?>? blockedByThem,
      Value<DateTime?>? createdDate,
      Value<DateTime?>? updatedDate,
      Value<bool?>? archive,
      Value<int>? rowid}) {
    return ConversationsCompanion(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      businessId: businessId ?? this.businessId,
      groupId: groupId ?? this.groupId,
      businessUserId: businessUserId ?? this.businessUserId,
      businessAddressId: businessAddressId ?? this.businessAddressId,
      chatId: chatId ?? this.chatId,
      chatCategory: chatCategory ?? this.chatCategory,
      businessChatCategoryId:
          businessChatCategoryId ?? this.businessChatCategoryId,
      clearedAt: clearedAt ?? this.clearedAt,
      pin: pin ?? this.pin,
      mute: mute ?? this.mute,
      deleted: deleted ?? this.deleted,
      active: active ?? this.active,
      user: user ?? this.user,
      employee: employee ?? this.employee,
      members: members ?? this.members,
      admins: admins ?? this.admins,
      business: business ?? this.business,
      groupData: groupData ?? this.groupData,
      blockedByMe: blockedByMe ?? this.blockedByMe,
      type: type ?? this.type,
      blockedByThem: blockedByThem ?? this.blockedByThem,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      archive: archive ?? this.archive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (senderId.present) {
      map['senderId'] = Variable<String>(senderId.value);
    }
    if (receiverId.present) {
      map['receiverId'] = Variable<String>(receiverId.value);
    }
    if (businessId.present) {
      map['businessId'] = Variable<String>(businessId.value);
    }
    if (groupId.present) {
      map['groupId'] = Variable<String>(groupId.value);
    }
    if (businessUserId.present) {
      map['businessUserId'] = Variable<String>(businessUserId.value);
    }
    if (businessAddressId.present) {
      map['businessAddressId'] = Variable<String>(businessAddressId.value);
    }
    if (chatId.present) {
      map['chatId'] = Variable<String>(chatId.value);
    }
    if (chatCategory.present) {
      map['chatCategory'] = Variable<String>(chatCategory.value);
    }
    if (businessChatCategoryId.present) {
      map['businessChatCategoryId'] =
          Variable<String>(businessChatCategoryId.value);
    }
    if (clearedAt.present) {
      map['clearedAt'] = Variable<int>(
          Conversations.$converterclearedAt.toSql(clearedAt.value));
    }
    if (pin.present) {
      map['pin'] = Variable<int>(Conversations.$converterpin.toSql(pin.value));
    }
    if (mute.present) {
      map['mute'] =
          Variable<int>(Conversations.$convertermute.toSql(mute.value));
    }
    if (deleted.present) {
      map['deleted'] =
          Variable<int>(Conversations.$converterdeleted.toSql(deleted.value));
    }
    if (active.present) {
      map['active'] =
          Variable<int>(Conversations.$converteractive.toSql(active.value));
    }
    if (user.present) {
      map['user'] =
          Variable<String>(Conversations.$converteruser.toSql(user.value));
    }
    if (employee.present) {
      map['employee'] = Variable<String>(
          Conversations.$converteremployee.toSql(employee.value));
    }
    if (members.present) {
      map['members'] = Variable<String>(
          Conversations.$convertermembers.toSql(members.value));
    }
    if (admins.present) {
      map['admins'] =
          Variable<String>(Conversations.$converteradmins.toSql(admins.value));
    }
    if (business.present) {
      map['business'] = Variable<String>(
          Conversations.$converterbusiness.toSql(business.value));
    }
    if (groupData.present) {
      map['groupData'] = Variable<String>(
          Conversations.$convertergroupData.toSql(groupData.value));
    }
    if (blockedByMe.present) {
      map['blockedByMe'] = Variable<int>(blockedByMe.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (blockedByThem.present) {
      map['blockedByThem'] = Variable<int>(blockedByThem.value);
    }
    if (createdDate.present) {
      map['createdDate'] = Variable<int>(
          Conversations.$convertercreatedDate.toSql(createdDate.value));
    }
    if (updatedDate.present) {
      map['updatedDate'] = Variable<int>(
          Conversations.$converterupdatedDate.toSql(updatedDate.value));
    }
    if (archive.present) {
      map['archive'] =
          Variable<int>(Conversations.$converterarchive.toSql(archive.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConversationsCompanion(')
          ..write('id: $id, ')
          ..write('senderId: $senderId, ')
          ..write('receiverId: $receiverId, ')
          ..write('businessId: $businessId, ')
          ..write('groupId: $groupId, ')
          ..write('businessUserId: $businessUserId, ')
          ..write('businessAddressId: $businessAddressId, ')
          ..write('chatId: $chatId, ')
          ..write('chatCategory: $chatCategory, ')
          ..write('businessChatCategoryId: $businessChatCategoryId, ')
          ..write('clearedAt: $clearedAt, ')
          ..write('pin: $pin, ')
          ..write('mute: $mute, ')
          ..write('deleted: $deleted, ')
          ..write('active: $active, ')
          ..write('user: $user, ')
          ..write('employee: $employee, ')
          ..write('members: $members, ')
          ..write('admins: $admins, ')
          ..write('business: $business, ')
          ..write('groupData: $groupData, ')
          ..write('blockedByMe: $blockedByMe, ')
          ..write('type: $type, ')
          ..write('blockedByThem: $blockedByThem, ')
          ..write('createdDate: $createdDate, ')
          ..write('updatedDate: $updatedDate, ')
          ..write('archive: $archive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  late final Messages messages = Messages(this);
  late final Conversations conversations = Conversations(this);
  Future<int> deleteMessage(String var1) {
    return customUpdate(
      'DELETE FROM messages WHERE id = ?1',
      variables: [Variable<String>(var1)],
      updates: {messages},
      updateKind: UpdateKind.delete,
    );
  }

  Selectable<Message> getMessage(String? var1, String? var2) {
    return customSelect(
        'SELECT * FROM messages WHERE(senderId = ?1 AND receiverId = ?2)OR(receiverId = ?1 AND senderId = ?2)',
        variables: [
          Variable<String>(var1),
          Variable<String>(var2)
        ],
        readsFrom: {
          messages,
        }).asyncMap(messages.mapFromRow);
  }

  Selectable<Conversation> getConversation(
      String? var1, String? var2, int? var3) {
    return customSelect(
        'SELECT * FROM conversations WHERE senderId = ?1 AND receiverId = ?2 AND type = ?3',
        variables: [
          Variable<String>(var1),
          Variable<String>(var2),
          Variable<int>(var3)
        ],
        readsFrom: {
          conversations,
        }).asyncMap(conversations.mapFromRow);
  }

  Selectable<String?> getGroups() {
    return customSelect('SELECT groupId FROM conversations WHERE type = 3',
        variables: [],
        readsFrom: {
          conversations,
        }).map((QueryRow row) => row.readNullable<String>('groupId'));
  }

  Selectable<Conversation> getBusinessConversation(
      String? var1, String? var2, int? var3) {
    return customSelect(
        'SELECT * FROM conversations WHERE senderId = ?1 AND businessId = ?2 AND type = ?3 AND receiverId IS NULL AND active = 1',
        variables: [
          Variable<String>(var1),
          Variable<String>(var2),
          Variable<int>(var3)
        ],
        readsFrom: {
          conversations,
        }).asyncMap(conversations.mapFromRow);
  }

  Selectable<Conversation> getEmployeeBusinessConversation(
      String? var1, String? var2, int? var3, String? var4, String? var5) {
    return customSelect(
        'SELECT * FROM conversations WHERE senderId = ?1 AND businessId = ?2 AND type = ?3 AND receiverId = ?4 AND chatCategory = ?5 AND active = 1',
        variables: [
          Variable<String>(var1),
          Variable<String>(var2),
          Variable<int>(var3),
          Variable<String>(var4),
          Variable<String>(var5)
        ],
        readsFrom: {
          conversations,
        }).asyncMap(conversations.mapFromRow);
  }

  Selectable<int> findConversation(String? var1, String? var2) {
    return customSelect(
        'SELECT COUNT(*) AS _c0 FROM conversations WHERE senderId = ?1 AND receiverId = ?2',
        variables: [
          Variable<String>(var1),
          Variable<String>(var2)
        ],
        readsFrom: {
          conversations,
        }).map((QueryRow row) => row.read<int>('_c0'));
  }

  Selectable<Conversation> getGroupConversation(String? var1, String? var2) {
    return customSelect(
        'SELECT * FROM conversations WHERE senderId = ?1 AND groupId = ?2 AND active = 1',
        variables: [
          Variable<String>(var1),
          Variable<String>(var2)
        ],
        readsFrom: {
          conversations,
        }).asyncMap(conversations.mapFromRow);
  }

  Selectable<Conversation> getGroupConversationDeActive(
      String? var1, String? var2) {
    return customSelect(
        'SELECT * FROM conversations WHERE senderId = ?1 AND groupId = ?2 AND active = 0',
        variables: [
          Variable<String>(var1),
          Variable<String>(var2)
        ],
        readsFrom: {
          conversations,
        }).asyncMap(conversations.mapFromRow);
  }

  Future<int> deleteGroup(String? var1) {
    return customUpdate(
      'DELETE FROM conversations WHERE chatId = ?1 AND active = 0',
      variables: [Variable<String>(var1)],
      updates: {conversations},
      updateKind: UpdateKind.delete,
    );
  }

  Selectable<Conversation> getBusinessConversationByChatId(String? var1) {
    return customSelect(
        'SELECT * FROM conversations WHERE chatId = ?1 AND type = 2 AND active = 1',
        variables: [
          Variable<String>(var1)
        ],
        readsFrom: {
          conversations,
        }).asyncMap(conversations.mapFromRow);
  }

  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [messages, conversations];
}
