import 'package:flutter/gestures.dart';
import 'package:flutter_linkify/flutter_linkify.dart';

class TagElement extends LinkableElement {
  final String userId;
  final void Function(String)? onTagTap;

  TagElement(String text, this.userId, this.onTagTap)
      : super(text, 'tag://$userId');

  @override
  GestureRecognizer? get recognizer {
    // Disable tap event for 'all'
    if (userId == 'all') {
      return null;
    } else {
      return TapGestureRecognizer()..onTap = () => onTagTap?.call(userId);
    }
  }
}
