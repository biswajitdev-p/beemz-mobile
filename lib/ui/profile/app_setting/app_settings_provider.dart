part of 'app_settings_view.dart';

class AppSettingsProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  DateTime? selectedDate;
  String inActiveDate = "";

  AppSettingsProvider(super.context);

  @override
  void onCreate() {
    selectedDate = DateTime.now();
    super.onCreate();
  }

  void checkAppUpdates() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    if (Platform.isAndroid) {
      launchUrl("https://play.google.com/store/apps/details?id=${packageInfo.packageName}&hl=en-GB");
    } else {
      launchUrl("https://apps.apple.com/us/app/beemz/id1609866877");
    }
  }

  void checkVersion() {
    Navigator.of(context).pushNamed(VersionView.routeName);
  }

  void deleteAccount({String? inActiveDate}) {
    var inActiveRequest = InactiveRequest(status: pref.userData?.status == 0 ? 1 : 0, endDate: inActiveDate);
    processData(
      _authRepository.inactiveAccount(inActiveRequest),
      onSuccess: (data) {
        pref.userData = pref.userData?.copyWith(status: pref.userData?.status == 0 ? 1 : 0);
        inActiveDate = "";
        notifyListeners();
      },
    );
  }

  void openDatePicker() async {
    var pickedDate = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendar,
      context: context,
      initialDate: selectedDate!,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
      firstDate: DateTime.now(),
      lastDate: DateTime(2200),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      inActiveDate = formattedDate;
      selectedDate = pickedDate;
      notifyListeners();
    }
  }
}
