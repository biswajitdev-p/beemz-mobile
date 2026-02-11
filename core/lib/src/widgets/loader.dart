import 'package:core/src/base/app_scope.dart';
import 'package:flutter/material.dart';

class LoadingDialog extends Loader {
  @override
  Widget buildLoader() => const CircularProgressIndicator.adaptive();
}
