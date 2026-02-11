import 'package:core/core.dart';

import 'config/development.dart';
import 'config/production.dart';
import 'config/staging.dart';

export 'config/development.dart';
export 'config/production.dart';
export 'config/staging.dart';

class EnvironmentImpl extends Environment {
  const EnvironmentImpl(BaseConfig config) : super(config);

  static const development = EnvironmentImpl(DevelopmentConfig());
  static const production = EnvironmentImpl(ProductionConfig());
  static const staging = EnvironmentImpl(StagingConfig());

  factory EnvironmentImpl.fromEnvironment() {
    const env = String.fromEnvironment("ENV", defaultValue: "DEV");
    switch (env) {
      case "STAG":
        return staging;
      case "PROD":
        return production;
      default:
        return development;
    }
  }
}
