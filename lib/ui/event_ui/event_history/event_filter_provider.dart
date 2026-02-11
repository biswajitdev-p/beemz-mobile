part of 'event_filter_view.dart';

class EventFilterProvider extends BaseProvider {
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  TextEditingController reasonController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  final DateRangePickerController datePickerController = DateRangePickerController();
  List<String>? selectedDate;
  String? startedDate;
  String? endDate;

  EventFilterProvider(super.context, {required this.selectedDate}) {
    showCalenderDate(isFromNew: true);
  }

  @override
  void onCreate() {
    super.onCreate();
  }

  onTapSelectDate() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: Container(
            height: context.height * .5,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            child: SfDateRangePicker(
              controller: datePickerController,
              initialSelectedDate: DateTime.now(),
              headerHeight: 60,
              view: DateRangePickerView.month,
              selectionMode: DateRangePickerSelectionMode.extendableRange,
              headerStyle: DateRangePickerHeaderStyle(
                textStyle: Theme.of(context).textTheme.headlineLarge?.copyWith(fontSize: 18, color: context.colorScheme.primary),
              ),
              showActionButtons: true,
              cancelText: S.of(context).cancel,
              confirmText: S.of(context).ok,
              onSubmit: (value) {
                if (value != null) {
                  showCalenderDate();
                }
              },
              onCancel: () {
                Navigator.pop(context);
              },
              initialSelectedRange: (selectedDate ?? []).isNotEmpty ? PickerDateRange(getStartDate(), getEndDate()) : null,
            ),
          ),
        );
      },
    );
  }

  void clearDates() {
    selectedDate=null;
    dateController.clear();
    startedDate="";
    endDate="";
    datePickerController.selectedRange = null;

    notifyListeners();
  }

  void showCalenderDate({bool isFromNew = false}) {
    if (!isFromNew) {
      selectedDate = getDaysInBetween(
          datePickerController.selectedRange!.startDate!, datePickerController.selectedRange?.endDate ?? datePickerController.selectedRange!.startDate!);
    }
    // Log.debug("GetAllSelectedDates: $selectedDate");

    if ((selectedDate ?? []).isNotEmpty) {
      startedDate = (selectedDate ?? []).first;
      endDate = (selectedDate ?? []).last;
      dateController.text = "${startedDate ?? ""}" "  " "${endDate ?? startedDate}";
    }

    if (!isFromNew) {
      Navigator.pop(context);
    }
    notifyListeners();
  }

  List<String> getDaysInBetween(DateTime startDate, DateTime endDate) {
    List<DateTime> days = [];
    for (int i = 0; i <= endDate.difference(startDate).inDays; i++) {
      days.add(startDate.add(Duration(days: i)));
    }
    return days.map((e) => e.toLocalString("yyyy-MM-dd")).toList();
  }

  void applyFilter() {
    // Log.debug("GetSelectedDate: $selectedDate");
    if ((selectedDate ?? []).isNotEmpty) {
      Navigator.of(context).pop(selectedDate);
    } else {
      showErrorMessage("please select at least one date");
    }
  }

  void resetFilter() {
    Navigator.of(context).pop([]);
  }

  DateTime? getStartDate() {
    if ((selectedDate ?? []).isNotEmpty) {
      return DateTime.parse((selectedDate ?? []).first);
    }
    return null;
  }

  DateTime? getEndDate() {
    if ((selectedDate ?? []).isNotEmpty) {
      return DateTime.parse((selectedDate ?? []).last);
    }
    return null;
  }
}
