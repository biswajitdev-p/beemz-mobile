part of 'event_filter_view.dart';

class EventFilterProvider extends BaseProvider {
  String areaName = 'Adajan - Surat';
  String areaRange = '01 - 05 km';
  String? startedDate;
  String? endDate;
  SelectionEvent event = SelectionEvent.public;

  TextEditingController dateController = TextEditingController();
  final DateRangePickerController datePickerController =
      DateRangePickerController();
  EventFilterProvider(super.context);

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
              minDate: DateTime.now().add(const Duration(days: 1)),
              view: DateRangePickerView.month,
              selectionMode: DateRangePickerSelectionMode.range,
              headerStyle: DateRangePickerHeaderStyle(
                textStyle: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 18, color: context.colorScheme.primary),
              ),
              showActionButtons: true,
              cancelText: "CANCEL",
              confirmText: "OK",
              onSubmit: (value) {
                if (value != null) {
                  showCalenderDate();
                }
              },
              onCancel: () {
                Navigator.pop(context);
              },
            ),
          ),
        );
      },
    );
  }

  void showCalenderDate() {
    startedDate = datePickerController.selectedRange?.startDate
        ?.toLocal()
        .toLocalString("yyyy-MM-dd");
    endDate = datePickerController.selectedRange?.endDate
        ?.toLocal()
        .toLocalString("yyyy-MM-dd");
    dateController.text = "${startedDate ?? ""}" " - " "${endDate ?? ""}";
    Navigator.pop(context);
    notifyListeners();
  }

  void onTapSelectedEvent(String key, SelectionEvent value) {
    if (key == "public") {
      event = value;
    } else {
      event = value;
    }
    notifyListeners();
  }
}

enum SelectionEvent { public, private }
