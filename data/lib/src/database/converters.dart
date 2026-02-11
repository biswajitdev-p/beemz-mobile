import 'dart:convert';

import 'package:data/data.dart';
import 'package:drift/drift.dart';
import 'package:helpers/helpers.dart';

class ChatUserConverter extends TypeConverter<ChatUser?, String?> {
  @override
  ChatUser? fromSql(String? fromDb) {
    return fromDb.isNullOrEmpty ? null : ChatUser.fromJson(jsonDecode(fromDb!));
  }

  @override
  String? toSql(ChatUser? value) {
    return value == null ? null : jsonEncode(value.toJson());
  }
}

class ChatEmployeeConverter extends TypeConverter<List<ChatUser>?, String?> {
  @override
  List<ChatUser>? fromSql(String? fromDb) {
    return fromDb.isNullOrEmpty
        ? null
        : (jsonDecode(fromDb!) as List)
            .map((e) => ChatUser.fromJson(e))
            .toList();
    // ChatUser.fromJson(jsonDecode(fromDb!));
  }

  @override
  String? toSql(List<ChatUser>? value) {
    return value == null ? null : jsonEncode(value);
  }
}

class BusinessConverter extends TypeConverter<Business?, String?> {
  @override
  Business? fromSql(String? fromDb) {
    return fromDb.isNullOrEmpty ? null : Business.fromJson(jsonDecode(fromDb!));
  }

  @override
  String? toSql(Business? value) {
    return value == null ? null : jsonEncode(value.toJson());
  }
}

class StringMapConverter extends TypeConverter<Map<String, dynamic>, String> {
  @override
  Map<String, dynamic> fromSql(String fromDb) {
    return fromDb.isNullOrEmpty
        ? {}
        : jsonDecode(fromDb) as Map<String, dynamic>;
  }

  @override
  String toSql(Map<String, dynamic> value) {
    return jsonEncode(value);
  }
}

class GroupConverter extends TypeConverter<Group?, String?> {
  @override
  Group? fromSql(String? fromDb) {
    return fromDb.isNullOrEmpty ? null : Group.fromJson(jsonDecode(fromDb!));
  }

  @override
  String? toSql(Group? value) {
    return value == null ? null : jsonEncode(value.toJson());
  }
}

class GeoTagConverter extends TypeConverter<GeoTag?, String?> {
  @override
  GeoTag? fromSql(String? fromDb) {
    return fromDb.isNullOrEmpty ? null : GeoTag.fromJson(jsonDecode(fromDb!));
  }

  @override
  String? toSql(GeoTag? value) {
    return value == null ? null : jsonEncode(value.toJson());
  }
}

class DateTimeConverter extends TypeConverter<DateTime?, int?> {
  @override
  DateTime? fromSql(int? fromDb) {
    return (fromDb != null && 0 < fromDb)
        ? DateTime.fromMillisecondsSinceEpoch(fromDb)
        : null;
  }

  @override
  int toSql(DateTime? value) {
    return value?.millisecondsSinceEpoch ?? 0;
  }
}

class BooleanConverter extends TypeConverter<bool?, int?> {
  @override
  bool? fromSql(int? fromDb) {
    return fromDb == 1;
  }

  @override
  int toSql(bool? value) {
    return value == true ? 1 : 0;
  }
}

class ReactionListConverter
    extends TypeConverter<List<ReactionData>?, String?> {
  @override
  List<ReactionData>? fromSql(String? fromDb) {
    return (jsonDecode(fromDb ?? "[]") as List)
        .map((e) => ReactionData.fromJson(e))
        .toList();
  }

  @override
  String toSql(List<ReactionData>? value) {
    return jsonEncode(value);
  }
}

class ReplyDataConverter extends TypeConverter<ReplyData?, String?> {
  @override
  ReplyData? fromSql(String? fromDb) {
    return fromDb.isNullOrEmpty
        ? null
        : ReplyData.fromJson(jsonDecode(fromDb!));
  }

  @override
  String? toSql(ReplyData? value) {
    return value == null ? null : jsonEncode(value.toJson());
  }
}
// class MentionedDataConverter extends TypeConverter<List<Map<String, dynamic>>?, String?> {
//   @override
//   List<Map<String, dynamic>>? fromSql(String? fromDb) {
//     return fromDb.isNullOrEmpty ? null : jsonDecode(fromDb!);
//   }

//   @override
//   String? toSql(List<Map<String, dynamic>>? value) {
//     return value == null ? null : jsonEncode(value);
//   }
// }

class MentionedDataConverter extends TypeConverter<List<dynamic>?, String?> {
  @override
  List<dynamic>? fromSql(String? fromDb) {
    if (fromDb == null || fromDb.isEmpty) {
      return null;
    }
    // Decode the JSON string into a list of dynamic objects
    return jsonDecode(fromDb) as List<dynamic>;
  }

  @override
  String? toSql(List<dynamic>? value) {
    if (value == null) {
      return null;
    }
    return jsonEncode(value);
  }
}