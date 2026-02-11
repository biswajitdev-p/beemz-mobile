import 'package:core/core.dart';
import 'package:flutter/material.dart';

class LoadingDialog extends Loader {
  @override
  Widget buildLoader() {
    return const SizedBox.square(
      dimension: 84,
      child: Card(
        elevation: 0,
        child: Center(
          child: CircularProgressIndicator.adaptive(),
        ),
      ),
    );
  }
}
