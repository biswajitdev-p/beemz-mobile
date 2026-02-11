import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class PreferenceModule {
  @singleton
  @preResolve
  Future<AppPref> getPreference() async {
    var preference = await SharedPreferences.getInstance();
    return AppPref(preference);
  }
}
