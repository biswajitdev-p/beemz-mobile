import 'dart:async';

import 'package:flutter/material.dart';
import 'package:uni_links/uni_links.dart' as uni_links;

typedef DeepLinkCallBack = void Function(Uri uri);

class DeeplinkHelper {
  DeeplinkHelper();

  late final DeepLinkCallBack deepLinkCallBack;
  late final StreamSubscription _subscription;

  /// Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState({required void Function(Uri uri) deepLinkCallBack}) async {
    this.deepLinkCallBack = deepLinkCallBack;
    _subscription = uni_links.uriLinkStream.listen((uri) {
      debugPrint('url---------------->>>> ${uri}');
      if (uri != null) deepLinkCallBack(uri);
    });
  }

  Future<Uri?> getInitialUri() => uni_links.getInitialUri();

  void dispose() => _subscription.cancel();
}
