import 'dart:convert';
import 'package:dio/dio.dart';
import '../core/token_data.dart';

typedef TokenDataCallback = void Function(TokenData data);
typedef GetTokenCallback = String? Function();
typedef GetHeadersCallback = Map<String, dynamic> Function();

TokenData? parseTokenData(Response response) {
  String refreshToken = "";
  String accessToken = "";
  response.headers["set-cookie"]?.forEach((cookie) {
    cookie.split(";").forEach((part) {
      var value = part.split("=");
      switch (value[0].trim()) {
        case "accessToken":
          accessToken = value[1].trim();
          break;
        case "refreshToken":
          refreshToken = value[1].trim();
          break;
      }
    });
  });
  if (refreshToken.isNotEmpty && accessToken.isNotEmpty) {
    return TokenData(accessToken: accessToken, refreshToken: refreshToken);
  }
  return null;
}

const _encoder = JsonEncoder.withIndent('  ');
const _ansiEsc = '\x1B[';
const _ansiDefault = '${_ansiEsc}0m';

mixin LogMixin {
  void printRequest(Object? value, [String prefix = ""]) => _print(value, 208, prefix);

  void printError(Object? value, [String prefix = ""]) => _print(value, 196, prefix);

  void printResponse(Object? value, [String prefix = ""]) => _print(value, 77, prefix);

  void _print(Object? object, int foregroundColor, String prefix) {
    String content;
    if (object is Map || object is List) {
      content = _encoder.convert(object);
    } else {
      content = object.toString();
    }
    if (prefix.isNotEmpty) content = "$prefix: $content";
    content.split("\n").forEach((element) {
      print("${_ansiEsc}38;5;${foregroundColor}m$element$_ansiDefault");
    });
  }
}
