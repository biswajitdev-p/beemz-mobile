import 'dart:convert';
import 'package:dio/dio.dart';
import '../core/encryption.dart';
import 'interceptors.dart';

class EncryptionInterceptor extends InterceptorsWrapper with LogMixin {
  final Encryption encryption;
  final Encryption decryption;
  final bool logEnabled;

  EncryptionInterceptor({
    required String encryptionKey,
    required String encryptionIv,
    required String decryptionKey,
    required String decryptionIv,
    this.logEnabled = false,
  })  : encryption = Encryption.fromUtf8(key: encryptionKey, iv: encryptionIv),
        decryption = Encryption.fromUtf8(key: decryptionKey, iv: decryptionIv);

  EncryptionInterceptor.fromBase64({
    required String encryptionKey,
    required String encryptionIv,
    required String decryptionKey,
    required String decryptionIv,
    this.logEnabled = false,
  })  : encryption =
            Encryption.fromBase64(key: encryptionKey, iv: encryptionIv),
        decryption =
            Encryption.fromBase64(key: decryptionKey, iv: decryptionIv);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if ((options.data is Map<String, dynamic> && options.data.isNotEmpty) ||
        (options.data is Iterable && options.data.isNotEmpty)) {
      var cipherData = encryption.encrypt(jsonEncode(options.data));
      options.data = {"mac": cipherData.mac, "value": cipherData.value};
      //if (logEnabled) printRequest(options.data, "Encrypted Data--------");
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final responseData = response.data;
    if (responseData is Map<String, dynamic> &&
        responseData.isNotEmpty &&
        responseData.containsKey('mac') &&
        responseData.containsKey('value')) {
      var decrypted = decryption.decrypt(
          CipherData(mac: responseData["mac"], value: responseData["value"]));
      var decryptedData = jsonDecode(decrypted);
      response.data = decryptedData;
      if (logEnabled && (response.data is Map || response.data is List))
        printResponse(response.data, "Decrypted Data");
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    var requestData = err.requestOptions.data;
    if (requestData is Map && requestData.isNotEmpty) {
      var decrypted = encryption.decrypt(
          CipherData(mac: requestData["mac"], value: requestData["value"]));
      err.requestOptions.data = jsonDecode(decrypted);
    }
    super.onError(err, handler);
  }
}
