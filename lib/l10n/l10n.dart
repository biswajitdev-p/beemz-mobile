import 'package:flutter/widgets.dart';
import 'package:beemz/generated/l10n.dart';

export 'package:beemz/generated/l10n.dart';

extension LocalizationsX on BuildContext {
  S get l10n => S.of(this);
}
