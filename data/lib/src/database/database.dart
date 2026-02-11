library swapsies.data.database;

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:data/data.dart';
import 'package:data/src/database/converters.dart';
import 'package:drift/drift.dart';
import 'package:helpers/helpers.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

part 'database.g.dart';

part 'queries.dart';

@DriftDatabase(
  include: {'tables.drift'},
  queries: _queries,
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  // AppDatabase(super.e);

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 5) {
          await m.addColumn(messages, messages.replyMessage);
          await m.addColumn(messages, messages.reaction);
        }
        if (from < 6) {
          await m.addColumn(conversations, conversations.chatCategory);
        }
      },
    );
  }
  // The rest of the class can stay the same

  @override
  int get schemaVersion => 6;

  Future<void> insertMessages(List<Message> list) => batch((batch) {
        batch.insertAll(messages, list.map((e) => e.toCompanion(true)),
            mode: InsertMode.insertOrReplace);
      });

  Future<void> insertMessage(Message message) async {
    print(
        "${message} i am in insert  data function----------------------------------------------");
    await into(messages).insert(message, mode: InsertMode.replace);
    //replace
    //insertOrReplace
  }

  Future<void> updateMessage(Message message) async {
    print(
        "${message} i am in updateMessageupdateMessageupdateMessageupdateMessageupdateMessageupdateMessageupdateMessageupdateMessageupdateMessageupdateMessage  data function----------------------------------------------");
    // await (update(messages)..where((tbl) => tbl.id.equals(message.id ?? "")))
    //     .write(message);

    await (update(messages)..where((tbl) => tbl.id.equals(message.id ?? "")))
        .write(message);
  }

  Future<Message> getMessageData(String id) async {
    print(
        "i am in getmeage data function----------------------------------------------");
    return (select(messages)..where((tbl) => (tbl.id.equals(id)))).getSingle();
    /*if(mId.isNullOrEmpty){
      return (select(messages)..where((tbl) => (tbl.id.equals(id)))).getSingle();
    } else {
      return (select(messages)..where((tbl) => (tbl.id.equals(id)) | (tbl.mId.equals(mId)))).getSingle();
    }*/
  }

  Future<Message?> getLastRecentMessageByConversationIDForPersonal(
      String userId, String receiverId) async {
    return (select(messages)
          ..where((tbl) =>
              (tbl.senderId.equals(userId) &
                  tbl.receiverId.equals(receiverId)) |
              (tbl.senderId.equals(receiverId) & tbl.receiverId.equals(userId)))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.desc)
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<Message?> getLastRecentMessageByConversationIDForGroups(
      String conversationId) async {
    return (select(messages)
          ..where((tbl) => tbl.chatId.equals(conversationId))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.desc)
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> insertConversation(Conversation conv) async {
    // inspect(conversations);
    print("conversationsconversationsconversationsconversationsconversations");
    await into(conversations).insert(conv, mode: InsertMode.insertOrReplace);
  }

  Future<Conversation> getChatUserData(String userID) async {
    return (select(conversations)
          ..where((tbl) => (tbl.receiverId.equals(userID))))
        .getSingle();
  }

  Future<void> clearAllTables() async {
    await Future.wait([delete(messages).go(), delete(conversations).go()]);
  }

  Future<void> alterTable(String tableName, String columnName) async {
    print("${tableName},1233333333333333333333333333333333");
    print("${columnName},44444444444444444444444444444444444444444444");

    // Open the database
    Database database = await openDatabase(
      join(await getDatabasesPath(), 'app_database.sqlite'),
      version: 1,
    );
    // Add a new column to the existing table
    // await database.execute("ALTER TABLE conversations ADD COLUMN businessChatCatgoryIdNew TEXT");
    await database.execute(
        "ALTER TABLE conversations ADD COLUMN businessChatCategoryId TEXT");
  }

  Future<List<InboxDetails>> getInboxDetails(String uId) async {
    return (customSelect(
      // 'SELECT c.id, c.senderId, c.receiverId, c.user, c.businessId, c.chatId , c.pin, c.deleted ,c.active, c.mute, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate, (SELECT count(*) FROM messages WHERE readStatus != 3 AND (receiverId = ?1) AND (senderId = c.receiverId) AND chatId = c.chatId) as unreadCount, m.id as mId, m.message, m.readStatus, m.deletedStatus, m.msgType, m.isForwarded, m.senderId as messageSenderId, m.createdDate as messageDate from conversations c LEFT JOIN messages m On c.receiverId = m.senderId OR c.receiverId=m.receiverId AND c.chatId = m.chatId and (c.receiverId != ?1 AND m.convType = 1) WHERE (c.senderId = ?1 AND c.type = 1) and m.deletedStatus != 1 GROUP BY c.id HAVING max(m.createdDate) OR (max(m.createdDate) IS NULL) ORDER BY c.pin=1 ,m.createdDate DESC',
      // 'SELECT c.id, c.senderId, c.receiverId, c.user, c.businessId, c.chatId , c.pin, c.deleted ,c.active, c.mute, c.chatCategory, c.businessChatCategoryId, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate, (SELECT count(*) FROM messages WHERE readStatus != 3 AND (receiverId = ?1) AND (senderId = c.receiverId) AND chatId = c.chatId) as unreadCount, m.id as mId, m.message, m.readStatus, m.deletedStatus, m.msgType, m.convType, m.isForwarded, m.reaction, m.senderId as messageSenderId, m.createdDate as messageDate from conversations c LEFT JOIN messages m On c.receiverId = m.senderId OR c.receiverId=m.receiverId AND c.chatId = m.chatId and (c.receiverId != ?1 AND m.convType  = 1) WHERE (c.senderId = ?1 AND m.convType  = 1) and m.deletedStatus != 1 GROUP BY c.id HAVING max(m.createdDate) OR (max(m.createdDate) IS NULL) ORDER BY c.pin=1 ,m.createdDate DESC',
      ///* Remove chat id comparisons to get latest last message [ABOVE Query is old one]
      'SELECT c.id, c.senderId, c.receiverId, c.user, c.businessId, c.chatId , c.pin, c.deleted ,c.active, c.mute, c.chatCategory, c.businessChatCategoryId, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate, (SELECT count(*) FROM messages WHERE readStatus != 3 AND (receiverId = ?1) AND (senderId = c.receiverId) AND chatId = c.chatId) as unreadCount, m.id as mId, m.message, m.readStatus, m.deletedStatus, m.msgType, m.convType, m.isForwarded, m.reaction, m.senderId as messageSenderId, m.createdDate as messageDate from conversations c LEFT JOIN messages m On c.receiverId = m.senderId OR c.receiverId=m.receiverId AND (c.receiverId != ?1 AND m.convType  = 1) WHERE (c.senderId = ?1 AND m.convType  = 1) and m.deletedStatus != 1 GROUP BY c.id HAVING max(m.createdDate) OR (max(m.createdDate) IS NULL) ORDER BY c.pin=1 ,m.createdDate DESC',
      // 'SELECT c.id, c.senderId, c.receiverId, c.user, c.businessId, c.chatId , c.pin, c.deleted ,c.active, c.mute, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate, (SELECT count(*) FROM messages WHERE readStatus != 3 AND (receiverId = ?1) AND (senderId = c.receiverId) AND chatId = c.chatId) as unreadCount, m.id as mId, m.message, m.readStatus, m.deletedStatus, m.msgType, m.isForwarded, m.senderId as messageSenderId, m.createdDate as messageDate from conversations c LEFT JOIN messages m On c.receiverId = m.senderId OR c.receiverId=m.receiverId AND c.chatId = m.chatId and (c.receiverId != ?1 AND m.convType  = 1) WHERE (c.senderId = ?1 AND m.convType  = 1) and m.deletedStatus != 1 GROUP BY c.id HAVING max(m.createdDate) ORDER BY c.pin=1 ,m.createdDate DESC',
      variables: [Variable.withString(uId)],
      readsFrom: {
        conversations,
        messages
      }, // used for the stream: the stream will update when either table changes
    )).get().then((value) => value.map((e) {
          if (e.data["user"] != null)
            e.data["user"] = jsonDecode(e.data["user"]);
          if (e.data['archive'] == null) e.data["archive"] = 0;
          return InboxDetails.fromJson(e.data);
        }).toList());
  }

  Future<List<InboxDetails>> getBusinessInboxDetails(String uId) async {
    return (customSelect(
      'SELECT c.id, c.senderId, c.receiverId,c.businessId, c.user, c.employee, c.business, c.businessUserId, c.chatCategory ,c.businessChatCategoryId, c.businessAddressId , c.businessId,c.chatId , c.pin, c.deleted ,c.active, c.mute, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate, (SELECT count(*) FROM messages WHERE readStatus != 3 AND senderId != ?1 AND convType = 2 AND chatId = c.chatId) as unreadCount, m.id as mId, m.message, m.readStatus, m.reaction, m.deletedStatus, m.msgType, m.convType, m.isForwarded, m.userName, m.senderId as messageSenderId, m.createdDate as messageDate from conversations c LEFT JOIN messages m On c.chatId = m.chatId WHERE (m.chatId IS NULL and c.type = 2) OR (c.type = 2 and m.deletedStatus != 1) GROUP BY c.id HAVING max(m.createdDate) OR (max(m.createdDate) IS NULL) ORDER BY c.pin=1 ,m.createdDate DESC',
      // 'SELECT c.id, c.senderId, c.receiverId,c.businessId, c.user, c.employee, c.business, c.businessUserId , c.businessAddressId , c.businessId,c.chatId , c.pin, c.deleted ,c.active, c.mute, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate, (SELECT count(*) FROM messages WHERE readStatus != 3 AND senderId != ?1 AND convType = 2 AND chatId = c.chatId) as unreadCount, m.id as mId, m.message, m.readStatus, m.deletedStatus, m.msgType, m.isForwarded, m.senderId as messageSenderId, m.createdDate as messageDate from conversations c LEFT JOIN messages m On c.chatId = m.chatId WHERE (m.chatId IS NULL and c.type = 2) OR (c.type = 2 and m.deletedStatus != 1) GROUP BY c.id HAVING max(m.createdDate) ORDER BY c.pin=1 ,m.createdDate DESC',
      variables: [Variable.withString(uId)],
      readsFrom: {
        conversations,
        messages
      }, // used for the stream: the stream will update when either table changes
    )).get().then((value) => value.map((e) {
          print('====+++++++====+++== Businness datta');
          print(
              '====+++++++====+++== Businness datta : ${jsonDecode(e.data["business"])}');
          e.data["business"] = e.data["business"] == null
              ? <String, dynamic>{}
              : jsonDecode(e.data["business"]);
          e.data["user"] = e.data["user"] == null
              ? <String, dynamic>{}
              : jsonDecode(e.data["user"]);
          if (e.data['archive'] == null) e.data["archive"] = 0;
          e.data["employee"] =
              e.data["employee"] == null ? [] : jsonDecode(e.data["employee"]);
          return InboxDetails.fromJson(e.data);
        }).toList());
  }

  Future<List<InboxDetails>> getGroupInboxDetails(String uId) async {
    return (customSelect(
      'SELECT c.id, c.senderId, c.receiverId, c.groupId, c.user, c.admins, c.members, c.groupData, c.chatId , c.chatCategory ,c.businessChatCategoryId, c.pin, c.deleted ,c.active, c.mute, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate, (SELECT count(*) FROM messages WHERE readStatus < 3 AND senderId != ?1 AND convType = 3 AND chatId = c.chatId) as unreadCount, m.id as mId, m.message, m.readStatus, m.deletedStatus, m.msgType, m.convType, m.isForwarded, m.reaction, m.senderId as messageSenderId, m.createdDate as messageDate from conversations c LEFT JOIN messages m On c.chatId = m.chatId WHERE (m.chatId IS NULL and c.type = 3) OR (c.type = 3 and m.deletedStatus != 1) GROUP BY c.chatId HAVING max(m.createdDate) OR (max(m.createdDate) IS NULL) ORDER BY c.pin=1 ,m.createdDate DESC',
      // 'SELECT c.id, c.senderId, c.receiverId, c.groupId, c.user, c.admins, c.members, c.groupData, c.chatId , c.pin, c.deleted ,c.active, c.mute, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate, (SELECT count(*) FROM messages WHERE readStatus < 3 AND senderId != ?1 AND convType = 3 AND chatId = c.chatId) as unreadCount, m.id as mId, m.message, m.readStatus, m.deletedStatus, m.msgType, m.convType, m.isForwarded, m.senderId as messageSenderId, m.createdDate as messageDate from conversations c LEFT JOIN messages m On c.chatId = m.chatId WHERE (m.chatId IS NULL and c.type = 3) OR (c.type = 3 and m.deletedStatus != 1) GROUP BY c.chatId HAVING max(m.createdDate) ORDER BY c.pin=1 ,m.createdDate DESC',
      variables: [Variable.withString(uId)],
      readsFrom: {
        conversations,
        messages
      }, // used for the stream: the stream will update when either table changes
    )).get().then((value) => value.map((e) {
          e.data["groupData"] = e.data["groupData"] == null
              ? <String, dynamic>{}
              : jsonDecode(e.data["groupData"]);
          e.data["admins"] =
              e.data["admins"] == null ? [] : jsonDecode(e.data["admins"]);
          e.data["members"] =
              e.data["members"] == null ? [] : jsonDecode(e.data["members"]);
          if (e.data['archive'] == null) e.data["archive"] = 0;
          return InboxDetails.fromJson(e.data);
        }).toList());
  }

  Future<InboxDetails?> getInboxData(String id, String rId) async {
    print("${conversations} --------------------------");
    print("${id} --------------------------");
    print("${rId} --------------------------");
    return (customSelect(
      'SELECT c.id, c.senderId, c.receiverId, c.user,c.businessId , c.chatId, c.pin, c.deleted ,c.active,c.chatCategory, c.mute, c.archive, c.blockedByMe , c.type , c.blockedByThem, c.createdDate FROM conversations AS c WHERE c.senderId = ?1 AND c.receiverId = ?2 AND c.type = 1',
      variables: [Variable.withString(id), Variable.withString(rId)],
      readsFrom: {conversations},
    )).getSingleOrNull().then((value) {
      //Log.error("GET_INBOX_DATA ==> $value");
      if (value == null) return null;
      value.data["user"] = value.data["user"] == null
          ? <String, dynamic>{}
          : jsonDecode(value.data["user"]);
      if (value.data['archive'] == null) value.data["archive"] = 0;
      return InboxDetails.fromJson(value.data);
    });
  }

  Future<InboxDetails?> getBusinessInboxData(
      String id, String rId, String selectMessage) async {
    return (customSelect(
      'SELECT c.id, c.senderId, c.receiverId,c.businessId, c.user, c.business, c.businessUserId ,c.businessAddressId ,c.chatCategory ,  c.businessId,c.chatId , c.pin, c.deleted ,c.active, c.mute, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate FROM conversations AS c WHERE c.senderId = ?1 AND c.businessId = ?2  AND c.type = 2 AND c.receiverId IS NULL AND c.active = 1 AND c.chatCategory = ?3',
      variables: [
        Variable.withString(id),
        Variable.withString(rId),
        Variable.withString(selectMessage)
      ],
      readsFrom: {conversations},
    )).getSingleOrNull().then((value) {
      print("${value} value---------------------");
      // Log.error("GET_INBOX_DATA ==> $value");
      if (value == null) return null;
      value.data["business"] = value.data["business"] == null
          ? <String, dynamic>{}
          : jsonDecode(value.data["business"]);
      value.data["user"] = value.data["user"] == null
          ? <String, dynamic>{}
          : jsonDecode(value.data["user"]);
      value.data["employee"] = value.data["employee"] == null
          ? []
          : jsonDecode(value.data["employee"]);
      if (value.data['archive'] == null) value.data["archive"] = 0;
      //   inspect(value.data);
      return InboxDetails.fromJson(value.data);
    });
  }

  Future<InboxDetails?> getEmployeeBusinessInboxData(
      String id, String rId, String eId) async {
    return (customSelect(
      'SELECT c.id, c.senderId, c.receiverId,c.businessId, c.user, c.employee, c.business, c.businessUserId , c.businessId,c.chatId , c.pin, c.deleted ,c.active, c.mute, c.archive, c.blockedByMe, c.type , c.blockedByThem, c.createdDate FROM conversations AS c WHERE c.senderId = ?1 AND c.businessId = ?2 AND c.type = 2 AND c.receiverId = ?3',
      variables: [
        Variable.withString(id),
        Variable.withString(rId),
        Variable.withString(eId)
      ],
      readsFrom: {conversations},
    )).getSingleOrNull().then((value) {
      if (value == null) return null;
      //   Log.error("GET_INBOX_DATA ==> ${value.data["employee"]}");
      value.data["business"] = value.data["business"] == null
          ? <String, dynamic>{}
          : jsonDecode(value.data["business"]);
      value.data["user"] = value.data["user"] == null
          ? <String, dynamic>{}
          : jsonDecode(value.data["user"]);
      if (value.data['archive'] == null) value.data["archive"] = 0;
      value.data["employee"] = value.data["employee"] == null
          ? []
          // ? <String, dynamic>{"_id": "", "name": "", "image": ""}
          : jsonDecode(value.data["employee"]);
      return InboxDetails.fromJson(value.data);
    });
  }

  Future<InboxDetails?> getGroupInboxData(String id, String rId) async {
    return (customSelect(
      'SELECT c.id, c.senderId, c.receiverId ,c.user, c.groupData, c.members, c.admins, c.groupId, c.chatId, c.pin, c.deleted , c.chatCategory , c.active, c.mute, c.archive, c.blockedByMe , c.type , c.blockedByThem, c.createdDate FROM conversations AS c WHERE c.senderId = ?1 AND c.groupId = ?2 AND c.type = 3',
      variables: [Variable.withString(id), Variable.withString(rId)],
      readsFrom: {conversations},
    )).getSingleOrNull().then((value) {
      print(
          "GET_INBOX_DATA ------------------------------------------------------==> $value");
      if (value == null) return null;

      value.data["groupData"] = value.data["groupData"] == null
          ? <String, dynamic>{}
          : jsonDecode(value.data["groupData"]);
      value.data["admins"] =
          value.data["admins"] == null ? [] : jsonDecode(value.data["admins"]);
      value.data["members"] = value.data["members"] == null
          ? []
          : jsonDecode(value.data["members"]);
      if (value.data['archive'] == null) value.data["archive"] = 0;
      return InboxDetails.fromJson(value.data);
    });
  }

  Future<int?> getUnreadCount(String id) {
    return (selectOnly(messages)
          ..where(messages.receiverId.equals(id))
          ..addColumns([messages.id.count()]))
        .map((p0) => p0.read(messages.id.count()))
        .getSingle();
  }

  Future<List<Message>> getMessages(String uId, String id) {
    return (select(messages)
          ..where((tbl) =>
              ((tbl.senderId.equals(uId) & tbl.receiverId.equals(id)) |
                  (tbl.senderId.equals(id) & tbl.receiverId.equals(uId))) &
              tbl.convType.equals(1) &
              (tbl.deletedStatus.isNotIn([1])) &
              (tbl.convType.isNotIn([13])))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();
  }

  Future<List<Message>> getAllFailMessages(
      {required int pendingStatus,
      required int failStatus,
      required String userId}) {
    return (select(messages)
          ..where((tbl) =>
              ((tbl.readStatus.equals(pendingStatus)) |
                  (tbl.readStatus.equals(failStatus))) &
              tbl.senderId.equals(userId) &
              (tbl.msgType.equals(1) | tbl.msgType.equals(8)) &
              (tbl.deletedStatus.isNotIn([1])))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();
  }

  Future deleteMessages(String uId, String id) {
    return (delete(messages)
          ..where((tbl) =>
              ((tbl.senderId.equals(uId) & tbl.receiverId.equals(id)) |
                  (tbl.senderId.equals(id) & tbl.receiverId.equals(uId))) &
              tbl.convType.equals(1)))
        .go();
  }

  Future<List<Message>> getBusinessMessages(String chatId) {
    return (select(messages)
          ..where((tbl) =>
              tbl.chatId.equals(chatId) & (tbl.deletedStatus.isNotIn([1])))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();
  }

  Future deleteBusinessMessages(String chatId) {
    return (delete(messages)..where((tbl) => tbl.chatId.equals(chatId))).go();
  }

  Future<List<Message>> getEmployeeBusinessMessages(String eId) {
    return (select(messages)
          ..where((tbl) =>
              (tbl.chatId.equals(eId) & (tbl.deletedStatus.isNotIn([1]))))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();
  }

  Future deleteEmployeeBusinessMessages(String eId) {
    return (delete(messages)..where((tbl) => (tbl.chatId.equals(eId)))).go();
  }

  Future<List<Message>> getGroupMessages(String gId) {
    return (select(messages)
          ..where((tbl) =>
              (tbl.groupId.equals(gId)) & (tbl.deletedStatus.isNotIn([1])))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();
  }

  Future deleteGroupMessages(String gId) {
    return (delete(messages)..where((tbl) => (tbl.groupId.equals(gId)))).go();
  }

  Future deleteConversation(String chatId) {
    return (delete(conversations)..where((tbl) => (tbl.chatId.equals(chatId))))
        .go();
  }

  Future<void> updateConversation(ChatUser chatUser) {
    return (update(conversations)
          ..where((tbl) => tbl.receiverId.equals(chatUser.id)))
        .write(ConversationsCompanion(user: Value(chatUser)));
  }

  Future<dynamic> updateBusinessUserConversation(
      ChatUser chatUser, String chatId) async {
    conversations.update()
      ..where((tbl) => tbl.chatId.equals(chatId))
      ..write(ConversationsCompanion(user: Value(chatUser)));
  }

  Future<void> updateBusinessConversation(Business business) {
    return (update(conversations)
          ..where((tbl) => tbl.receiverId.equals(business.id)))
        .write(ConversationsCompanion(business: Value(business)));
  }

  Future<void> updateConversationForEmployee(Conversation conversation) {
    return (update(conversations)
          ..where((tbl) => tbl.chatId.equals(conversation.chatId.toString())))
        .write(conversation);
  }

  Future<void> updateBlockStatus(dynamic data) {
    return (update(conversations)
          ..where((tbl) => tbl.receiverId.equals(data["from"])))
        .write(ConversationsCompanion(blockedByThem: Value(data["status"])));
  }

  Future<void> updateBlockStatusForMe(dynamic data) {
    return (update(conversations)
          ..where((tbl) => tbl.receiverId.equals(data["receiverId"])))
        .write(ConversationsCompanion(blockedByMe: Value(data["status"])));
  }

  Future<List<String>> getConversationReceivers() {
    return ((customSelect(
            'SELECT receiverId from conversations WHERE type = 1'))
        .get()
        .then((value) {
      return value.map((e) => e.data["receiverId"].toString()).toList();
    }));
  }

  Future<void> readAllMessagesData(String senderId, String time) {
    //  Log.success("readAllMessages $senderId");

    (select(messages)
          ..where((tbl) =>
              tbl.receiverId.equals(senderId) &
              tbl.convType.equals(1) &
              tbl.readStatus.isNotIn([4])))
        .get()
        .then((value) {
      value.forEach((element) {
        if (element.readDetails?.containsKey(senderId) ?? false) {
          element.readDetails?[senderId] = time;
          bool allRead = element.readDetails?.values.contains(null) ?? false;
          if (allRead) {
            element = element.copyWith(readStatus: const Value(3));
          }

          (update(messages).replace(element));
        }
      });
    });

    return (update(messages)
          ..where((tbl) =>
              tbl.senderId.equals(senderId) &
              tbl.convType.equals(1) &
              tbl.readStatus.isNotIn([4])))
        .write(const MessagesCompanion(readStatus: Value(3)));
  }

  Future<dynamic> readAllMessages(
      String senderId, String chatId, int time) async {
    // Log.success("readAllMessages $senderId");

    List<Message> list = await (select(messages)
          ..where((tbl) =>
              ((tbl.senderId.equals(senderId)
                  // & tbl.chatId.equals(chatId)
                  )) &
              tbl.convType.equals(1) &
              (tbl.deletedStatus.isNotIn([1])))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();

    print('=====================>> > > > UPDATE READ TIME ');
    return Future.wait(list.map((e) async {
      var readDetails = e.readDetails ?? {};
      readDetails[e.receiverId!] = time;
      print('=====================>> > > > ${e.readDetails}');

      await (update(messages)
            ..where((tbl) {
              return tbl.senderId.equals(senderId) &
                  tbl.convType.equals(1) &
                  tbl.readStatus.isNotIn([0]) &
                  tbl.readStatus.isNotIn([3]) &
                  tbl.readStatus.isNotIn([4]);
            }))
          .write(MessagesCompanion(
              readStatus: const Value(3), readDetails: Value(readDetails)));
    }));
  }

  Future<void> readMessage(dynamic data) {
    // Log.success("readMessageFromDB $data");
    return (update(messages)
          ..where((tbl) => tbl.id.equals(data["mId"] ?? data["id"])))
        .write(const MessagesCompanion(readStatus: Value(3)));
  }

  Future<void> readMessageData(dynamic data, Map<String, dynamic> readDetails) {
    //Log.success("readMessageDataFromDB $data");
    bool allRead = !readDetails.values.contains(null);
    return (update(messages)
          ..where((tbl) => tbl.id.equals(data["mId"] ?? data["id"])))
        .write(allRead
            ? MessagesCompanion(
                readStatus: const Value(3), readDetails: Value(readDetails))
            : MessagesCompanion(readDetails: Value(readDetails)));
  }

  Future<void> messageDelivered(dynamic data) {
    return (update(messages)
          ..where((tbl) =>
              tbl.id.equals(data["mId"] ?? data["id"]) &
              tbl.readStatus.isSmallerThanValue(3)))
        .write(const MessagesCompanion(readStatus: Value(2)));
  }

  Future<void> messageDeliveredData(
      dynamic data, Map<String, dynamic> deliveryDetails) {
    bool allDelivered = !deliveryDetails.values.contains(null);
    return (update(messages)
          ..where((tbl) =>
              tbl.id.equals(data["mId"] ?? data["id"]) &
              tbl.readStatus.isSmallerThanValue(3)))
        .write(allDelivered
            ? MessagesCompanion(
                readStatus: const Value(2),
                deliveryDetails: Value(deliveryDetails))
            : MessagesCompanion(deliveryDetails: Value(deliveryDetails)));
  }

  Future<void> readAllMessagesBySenders(String unreadIds) {
    return (update(messages)
          ..where((tbl) => tbl.senderId.isIn(unreadIds.split(","))))
        .write(const MessagesCompanion(readStatus: Value(3)));
  }

  Future<dynamic> readAllMessagesByChatId(
      String senderId, String chatId, String receiverId, int time) async {
    List<Message> list = await (select(messages)
          ..where((tbl) =>
              ((tbl.senderId.equals(senderId) & tbl.chatId.equals(chatId))) &
              tbl.convType.equals(3) &
              (tbl.deletedStatus.isNotIn([1])))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();

    return Future.wait(list.map((e) async {
      var readDetails = e.readDetails ?? {};
      readDetails[receiverId] = time;

      bool allRead = !readDetails.containsKey(null);

      await (update(messages)
            ..where((tbl) =>
                tbl.senderId.equals(senderId) &
                tbl.chatId.equals(chatId) &
                tbl.readStatus.isNotIn([4])))
          .write(allRead
              ? MessagesCompanion(readDetails: Value(readDetails))
              : MessagesCompanion(
                  readStatus: const Value(3), readDetails: Value(readDetails)));

      await (update(messages)
            ..where((tbl) =>
                tbl.senderId.equals(senderId) &
                tbl.convType.equals(1) &
                tbl.readStatus.isNotIn([4])))
          .write(MessagesCompanion(
              readStatus: const Value(3), readDetails: Value(readDetails)));
    }));
  }

  // Future<void> readAllMessagesByUser(String chatId, String senderId) {
  //   return (update(messages)
  //         ..where((tbl) =>
  //             tbl.senderId.isNotIn([senderId]) &
  //             tbl.chatId.equals(chatId) &
  //             tbl.readStatus.isNotIn([4])))
  //       .write(const MessagesCompanion(readStatus: Value(3)));
  // }

  // Future<void> readAllMessagesByUser(String chatId, String senderId) async {
  //   // Retrieve the list of messages before updating
  //   final messagesList = await (select(messages)
  //         ..where((tbl) =>
  //             tbl.senderId.isNotIn([senderId]) &
  //             tbl.chatId.equals(chatId) &
  //             tbl.readStatus.isNotIn([4])))
  //       .get();

  //   // Log all messages data before updating
  //   print('Messages to be updated:');
  //   messagesList.forEach((message) {
  //     print(
  //         'Message ID: ${message.id}, Sender: ${message.senderId}, Chat ID: ${message.chatId}, Read Status: ${message.readStatus}');
  //   });

  //   // Perform the update
  //   await (update(messages)
  //         ..where((tbl) =>
  //             tbl.senderId.isNotIn([senderId]) &
  //             tbl.chatId.equals(chatId) &
  //             tbl.readStatus.isNotIn([4])))
  //       .write(const MessagesCompanion(readStatus: Value(3)));

  //   // Log the successful update
  //   print(
  //       'Messages read status updated to 3 for chatId: $chatId, excluding sender: $senderId');
  // }


Future<void> readAllMessagesByUser(String chatId, String senderId) async {
  // Retrieve the list of messages before updating
  final messagesList = await (select(messages)
        ..where((tbl) =>
            tbl.senderId.isNotIn([senderId]) &
            tbl.chatId.equals(chatId) &
            tbl.readStatus.isNotIn([4])))
      .get();

  // Log all messages data before updating
  print('Messages to be updated (before update):${messagesList}');
  if (messagesList.isEmpty) {
    print('No messages match the given criteria.');
  } else {
    messagesList.forEach((message) {
      print('Message ID: ${message.id}, Sender: ${message.senderId}, Chat ID: ${message.chatId}, Read Status: ${message.readStatus}');
    });
  }

  // Perform the update
  final updateCount = await (update(messages)
        ..where((tbl) =>
            tbl.senderId.isNotIn([senderId]) &
            tbl.chatId.equals(chatId) &
            tbl.readStatus.isNotIn([4])))
      .write(const MessagesCompanion(readStatus: Value(3)));

  // Log the update operation and how many rows were affected
  print('Update operation completed:');
  if (updateCount > 0) {
    print('$updateCount messages updated to read status 3 for chatId: $chatId, excluding sender: $senderId.');
  } else {
    print('No messages were updated. Check if the filter conditions were correct.');
  }
}



  Future<void> readAllMessagesByBusinessEmployee(
      {required String chatId,
      required String employeeId,
      required String businessOwnerId}) {
    return (update(messages)
          ..where((tbl) =>
              tbl.senderId.isNotIn([employeeId, businessOwnerId]) &
              tbl.chatId.equals(chatId) &
              tbl.readStatus.isNotIn([4])))
        .write(const MessagesCompanion(readStatus: Value(3)));
  }

  Future<void> readAllMessagesByBusinessOwner(
      {required String chatId, required String customerId}) {
    return (update(messages)
          ..where((tbl) =>
              tbl.senderId.equals(customerId) &
              tbl.chatId.equals(chatId) &
              tbl.readStatus.isNotIn([4])))
        .write(const MessagesCompanion(readStatus: Value(3)));
  }

//{chatId: 640f0537fe945f7df10628d5, type: 2, businessUserId: 63c14e00b06b6dfe8966817b, from: 63c14e00b06b6dfe8966817b, event: readAllMessages, time: 1678770032040}
  Future<void> readAllMessagesByBusiness(String chatId, String senderId) {
    return (update(messages)
          ..where(
              (tbl) => tbl.chatId.equals(chatId) & tbl.readStatus.isNotIn([4])))
        .write(const MessagesCompanion(readStatus: Value(3)));
    /*return (update(messages)..where((tbl) => tbl.senderId.equals(senderId) & tbl.chatId.equals(chatId) & tbl.readStatus.isNotIn([4])))
        .write(const MessagesCompanion(readStatus: Value(3)));*/
  }

  // todo unused - by ajay
  Future<void> muteGroupConversation(String chatId) {
    return (update(conversations)..where((tbl) => tbl.chatId.equals(chatId)))
        .write(const ConversationsCompanion(mute: Value(true)));
  }

  Future<void> muteConversations(String id, bool isMute) {
    return (update(conversations)..where((tbl) => tbl.chatId.equals(id)))
        .write(ConversationsCompanion(mute: Value(isMute)));
  }

  Future<void> closeConversation(String chatId) {
    return (update(conversations)..where((tbl) => tbl.chatId.equals(chatId)))
        .write(const ConversationsCompanion(active: Value(false)));
  }

  Future<void> openConversation(String chatId) {
    return (update(conversations)..where((tbl) => tbl.chatId.equals(chatId)))
        .write(const ConversationsCompanion(active: Value(true)));
  }

  Future<int> addArchive(List<String> list) async {
    return (update(conversations)
          ..where(
            (table) => table.id.isIn(list),
          ))
        .write(const ConversationsCompanion(archive: Value(true)));
  }

  Future<void> removeArchive(List<String> list) {
    return (update(conversations)..where((table) => table.id.isIn(list)))
        .write(const ConversationsCompanion(archive: Value(false)));
  }

  Future<List<Message>> getAllMessages(String uId) {
    return (select(messages)
          ..where((tbl) =>
              (tbl.senderId.equals(uId)) |
              (tbl.receiverId.equals(uId)) & tbl.convType.equals(1))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();
  }

  Future<List<Message>> getAllEmployeeBusinessMessages(String eId) {
    return (select(messages)
          ..where((tbl) => (tbl.chatId.equals(eId)))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();
  }

  Future<List<Message>> getSearchedMessages(String keyword) {
    return (select(messages)
          ..where((tbl) =>
              (tbl.message.contains(keyword) | tbl.userName.contains(keyword)))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdDate, mode: OrderingMode.asc)
          ]))
        .get();
  }

List<dynamic> checkEmptyArray(dynamic field) {
    if (field == null) {
      return [];
    }
    if (field is List) {
      return field.isEmpty ? [] : field;
    }
    // If the field is a JSON string, decode it into a list
    try {
      return field is String ? jsonDecode(field) : [];
    } catch (e) {
      return [];
    }
  }

   Future<List<InboxDetails>> getInboxSearches(String keyword) {
    return (customSelect(
      'SELECT c.id, c.senderId, c.receiverId, c.user, c.employee, c.business, c.businessUserId, c.businessId, c.groupId, c.groupData, c.chatId, c.pin, c.deleted, c.active, c.mute, c.archive, c.blockedByMe, c.type, c.blockedByThem, c.createdDate, '
      '(SELECT count(*) FROM messages WHERE readStatus != 3 AND chatId = c.chatId) as unreadCount, '
      'm.id as mId, m.message, m.readStatus, m.deletedStatus, m.msgType, m.isForwarded, m.senderId as messageSenderId, m.createdDate as messageDate '
      'FROM conversations c '
      'LEFT JOIN messages m ON c.chatId = m.chatId '
      'WHERE c.chatId IN (SELECT chatId FROM messages WHERE message LIKE \'%$keyword%\' OR userName LIKE \'%$keyword%\') '
      'OR c.chatId IN (SELECT chatId FROM conversations WHERE user LIKE \'%$keyword%\') ' // checking user in conversations table
      'GROUP BY c.id HAVING max(m.createdDate) OR (max(m.createdDate) IS NULL) '
      'ORDER BY c.pin=1, m.createdDate DESC',
      readsFrom: {
        conversations,
        messages
      }, // used for the stream: the stream will update when either table changes
    )).get().then((value) {
      return value.map((e) {
        print("InboxDetailsFromJson: ${e.data}");

        // Handle different types based on the `type` value
        if (e.data["type"] == 1) {
          if (e.data["user"] != null) {
            e.data["user"] = jsonDecode(e.data["user"]);
          }
          if (e.data['archive'] == null) e.data["archive"] = 0;
        } else if (e.data["type"] == 2) {
          e.data["business"] = e.data["business"] == null
              ? <String, dynamic>{}
              : jsonDecode(e.data["business"]);
          e.data["user"] = e.data["user"] == null
              ? <String, dynamic>{}
              : jsonDecode(e.data["user"]);
          if (e.data['archive'] == null) e.data["archive"] = 0;

          // Check and ensure `employee` is not null, empty, or a valid array
          e.data["employee"] = checkEmptyArray(e.data["employee"]);
        } else if (e.data["type"] == 3) {
          // Handling the new case when type is 3 (as per your example object)

          // Handling `groupData` field
          e.data["groupData"] = e.data["groupData"] == null
              ? <String, dynamic>{}
              : jsonDecode(e.data["groupData"]);

          // Handle empty or null arrays for `admins` and `members`
          e.data["admins"] = checkEmptyArray(e.data["admins"]);
          e.data["members"] = checkEmptyArray(e.data["members"]);
          e.data["employee"] = checkEmptyArray(e.data["employee"]);
          // Set default value for `archive` if null
          if (e.data['archive'] == null) e.data["archive"] = 0;
        } else {
          // Fallback for unhandled types, you can add more cases here if needed
          e.data["groupData"] = e.data["groupData"] == null
              ? <String, dynamic>{}
              : jsonDecode(e.data["groupData"]);
          e.data["admins"] = checkEmptyArray(e.data["admins"]);
          e.data["members"] = checkEmptyArray(e.data["members"]);
          e.data["employee"] = checkEmptyArray(e.data["employee"]);
          if (e.data['archive'] == null) e.data["archive"] = 0;
        }

        // Return the mapped data as `InboxDetails` object
        return InboxDetails.fromJson(e.data);
      }).toList();
    });
  }


  Stream<int> unReadCount(String userId) {
    return _unreadCount(userId).watch().map((event) => event.length).distinct();
  }

  Selectable<QueryRow> _unreadCount(String userId) {
    return customSelect(
      /// Get all msg with archive
      // 'SELECT DISTINCT chatId FROM messages WHERE readStatus < 3 AND senderId != ?1',

      /// Get only un archive msg
      'SELECT DISTINCT chatId FROM messages WHERE chatId IN (SELECT chatId FROM conversations WHERE archive = 0) AND readStatus < 3 AND senderId != ?1 ',
      variables: [Variable.withString(userId)],
      readsFrom: {messages},
    );
  }

  Future<int> getUnReadCount(String userId) {
    return _unreadCount(userId).get().then((value) => value.length);
  }

  Stream<int> unReadArchiveCount(String userId) {
    return _unreadArchiveCount(userId)
        .watch()
        .map((event) => event.length)
        .distinct();
  }

  Selectable<QueryRow> _unreadArchiveCount(String userId) {
    return customSelect(
      /// Get all msg with archive
      // 'SELECT DISTINCT chatId FROM messages WHERE readStatus < 3 AND senderId != ?1',

      /// Get only archive msg
      'SELECT DISTINCT chatId FROM messages WHERE chatId IN (SELECT chatId FROM conversations WHERE archive = 1) AND readStatus < 3 AND senderId != ?1 ',
      variables: [Variable.withString(userId)],
      readsFrom: {messages},
    );
  }

  Future<int> getUnReadArchiveCount(String userId) {
    return _unreadArchiveCount(userId).get().then((value) => value.length);
  }

  Future<String> chatBackUp() async {
    return await getDatabasesPath();
  }

  /*Future<String> chatBackUp()  {
    return getDatabasesPathForLocal();
  }*/

  Future<bool> checkRestoreBackUp(String userId) async {
    String dbFolder = await getDatabasesPath();
    // String dbFolder = await getDatabasesPathForLocal();
    String filePath = "$dbFolder/backup/beemz_$userId.sqlite";
    File fileNew = File(filePath);
    if (await fileNew.absolute.exists()) {
      return true;
    } else {
      return false;
    }
  }

  Future<String> getDatabasesPathForLocal() async {
    return Platform.isIOS
        ? (await getApplicationDocumentsDirectory()).path
        : (await getExternalStorageDirectory())!.path;
  }
}
