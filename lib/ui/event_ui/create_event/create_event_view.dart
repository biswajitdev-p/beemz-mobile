import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:beemz/common/customCheckBoxListTile.dart';
import 'package:beemz/common/customSwitchListTile.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/event_ui/create_event/select_invite_people/select_invite_people_view.dart';
import 'package:beemz/ui/event_ui/event_create_cancel_view.dart';
import 'package:beemz/ui/event_ui/event_detail/event_detail_view.dart';
import 'package:beemz/ui/event_ui/guest_list/guest_list_view.dart';
import 'package:beemz/ui/event_ui/show_cancel_dialog.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/image_picker.dart';
import 'package:core/core.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:video_compress_v2/video_compress_v2.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

part 'create_event_provider.dart';

class CreateEventView extends StatefulWidget {
  const CreateEventView({Key? key}) : super(key: key);

  static const String routeName = "/create_event_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as EventModel?;

    return ChangeNotifierProvider(
      create: (context) => CreateEventProvider(context, eventArgument: argument),
      child: const CreateEventView(),
    );
  }

  @override
  State<CreateEventView> createState() => _CreateEventViewState();
}

class _CreateEventViewState extends State<CreateEventView> {
  /*Future<TimeOfDay?> showTimePickerDialog(BuildContext context) async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: Provider.of<CreateEventProvider>(context, listen: false).selectedTime,
    );
    return time;
  }*/

  @override
  Widget build(BuildContext context) {
  //  Log.error("Singletons.I.pref.businessData?.isApprove :${Singletons.I.pref.businessData?.isApprove}");
    return Scaffold(
        backgroundColor: AppColor.chatBackGround,
        appBar: CommonAppBar(
          title: Text(
            context.read<CreateEventProvider>().eventArgument != null ? S.of(context).updateEvent : S.of(context).createEvent,
          ),
          actions: [
            if (context.read<CreateEventProvider>().eventArgument!=null&&(context.read<CreateEventProvider>().eventArgument?.isGuestShow == 1 ||
                context.read<CreateEventProvider>().eventArgument?.userId == Singletons.I.pref.userData?.id)) ...[

              InkWell(
                onTap: context.read<CreateEventProvider>().onGuestList,
                child: AppImage.asset(
                  AppImages.list,
                  color: context.colorScheme.onPrimary,
                ),
              ),
              const Gap(10),
            ],
          ],
        ),
        body: GestureDetector(
          onTap: () => context.hideKeyboard(),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 25, bottom: 24),
              child: Form(
                key: context.read<CreateEventProvider>().formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      hint: Text(
                        'personal',
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                        ),
                      ),
                      style: context.textTheme.headlineLarge?.copyWith(
                        color: context.colorScheme.surfaceVariant,
                        fontSize: 16,
                      ),
                      icon: AppImage.squareAsset(
                        AppImages.iconsDownArrow,
                        color: context.colorScheme.surfaceVariant,
                        size: 10,
                      ),
                      items: [
                        DropdownMenuItem(
                          value: "0",
                          child: Text(
                            "personal",
                            style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          ),
                        ),
                        if ((((Singletons.I.pref.businessData != null && (Singletons.I.pref.businessData?.isApprove ?? 0) == 1) &&
                            (!(Singletons.I.pref.userData?.businessId ?? "").isNullOrEmpty ||
                                !(Singletons.I.pref.businessData?.id ?? "").isNullOrEmpty)) || context.read<CreateEventProvider>().eventArgument != null) && Singletons.I.pref.businessData?.isDeleted != 1)
                          DropdownMenuItem(
                            value: "1",
                            child: Text(
                              Singletons.I.pref.userData?.businessName ?? Singletons.I.pref.businessData?.name ?? "",
                              style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                            ),
                          )
                      ],
                      onChanged: context.read<CreateEventProvider>().eventArgument != null
                          ? null
                          : context.read<CreateEventProvider>().setSelectedEventType,
                      value: context.watch<CreateEventProvider>().selectedEventType,
                      decoration: const InputDecoration(
                        label: Text("categories"),

                      ),
                    ),
                    const Gap(24),
                    Text(
                      S.of(context).eventImageVideo,
                      style: context.textTheme.bodyLarge?.copyWith(
                        letterSpacing: 0.5,
                      ),
                    ),
                    const Gap(10),
                    postUploadView(
                      context: context,
                      mediaPath: context.watch<CreateEventProvider>().media,
                    ),
                    const Gap(24),
                    TextFormField(
                      controller: context.read<CreateEventProvider>().eventNameController,
                      validator: (value) => validateEmptyField(value, S.of(context).errorPleaseEnterTheEventname),
                      maxLength: context.read<CreateEventProvider>().eventLimitationData?.limitForTitle,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        counterText: '',
                        contentPadding: const EdgeInsets.all(16),
                        hintText: S.of(context).eventName,
                        label: Text(S.of(context).eventName,),
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                        ),
                      ),
                    ),
                    const Gap(24),
                    TextFormField(
                      controller: context.read<CreateEventProvider>().eventDescController,
                      validator: (value) => validateEmptyField(value, S.of(context).errorPleaseEnterTheEventDescription),
                      textInputAction: TextInputAction.newline,
                      maxLines: 4,
                      maxLength: context.read<CreateEventProvider>().eventLimitationData?.limitForDiscription,
                      decoration: InputDecoration(
                        counterText: '',
                        labelText: S.of(context).eventDesc,
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.all(16),
                        hintText: S.of(context).eventDesc,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                        ),
                      ),
                    ),
                    const Gap(24),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "max no. of location",
                            style: context.textTheme.titleMedium?.copyWith(
                              color: context.colorScheme.onSecondary,
                            ),
                          ),
                        ),
                        Text(
                          "${context.read<CreateEventProvider>().eventLimitationData?.noOfLocation}",
                          style: context.textTheme.titleMedium?.copyWith(
                            color: context.colorScheme.primary,
                          ),
                        )
                      ],
                    ),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: context.read<CreateEventProvider>().listOfLocation.isNotEmpty
                          ? const EdgeInsets.symmetric(vertical: 24)
                          : const EdgeInsets.only(top: 8),
                      itemCount: context.read<CreateEventProvider>().listOfLocation.length,
                      itemBuilder: (context, index) => Container(
                        /*padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: context.colorScheme.surfaceVariant),
                          color: context.colorScheme.onPrimary,
                        ),*/
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              // child: Text(context.watch<CreateEventProvider>().listOfLocation[index].physicalAddress ?? "", style: context.textTheme.titleMedium),
                              child: TextFormField(
                                controller: TextEditingController(
                                    text: context.watch<CreateEventProvider>().listOfLocation[index].physicalAddress ?? ""),
                                validator: (value) {
                                  if (context.read<CreateEventProvider>().listOfLocation.isEmpty) {
                                    if (value == null || value.isEmpty) {
                                      return S.of(context).errorPleaseSelectEventLocation;
                                    }
                                    return null;
                                  }
                                  return null;
                                },
                                onChanged: (value) {
                                  context
                                      .read<CreateEventProvider>()
                                      .onLocationValueChanged(context.read<CreateEventProvider>().listOfLocation[index], value);
                                },
                                readOnly: false,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.all(16),
                                  hintText: S.of(context).eventLocation,
                                  hintStyle: context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.surfaceVariant,
                                  ),
                                  suffixIcon: InkWell(
                                    onTap: () {},
                                    child: const AppImage.squareAsset(AppImages.locate),
                                  ),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => context.read<CreateEventProvider>().removeLocation(index),
                              child: const AppImage.squareAsset(AppImages.btnClose2),
                            ),
                          ],
                        ),
                      ),
                      separatorBuilder: (BuildContext context, int index) => const Gap(24),
                    ),
                    if (context.read<CreateEventProvider>().listOfLocation.length !=
                        context.read<CreateEventProvider>().eventLimitationData?.noOfLocation) ...[
                      // const Gap(24),
                      TextFormField(
                        controller: context.read<CreateEventProvider>().eventLocationController,
                        validator: (value) {
                          if (context.read<CreateEventProvider>().listOfLocation.isEmpty) {
                            if (value == null || value.isEmpty) {
                              return S.of(context).errorPleaseSelectEventLocation;
                            }
                            return null;
                          }
                          return null;
                        },
                        readOnly: true,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(16),
                          hintText: context.read<CreateEventProvider>().listOfLocation.isNotEmpty
                              ? "add another event location"
                              : S.of(context).eventLocation,
                          hintStyle: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant,
                          ),
                          suffixIcon: InkWell(
                            onTap: () {},
                            child: const AppImage.squareAsset(AppImages.locate),
                          ),
                        ),
                      ),
                      const Gap(24),
                      OutlinedButton(
                        onPressed: () {
                          context.read<CreateEventProvider>().onTapLocation();
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: context.colorScheme.onPrimary,
                        ),
                        child: Text(
                          S.of(context).btnSelectAddressFromMap,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: context.colorScheme.primary,
                          ),
                        ),
                      ),
                      const Gap(24),
                    ],
                    TextFormField(
                      readOnly: true,
                      onTap: () => context.read<CreateEventProvider>().showColorPicker(),
                      controller: context.read<CreateEventProvider>().eventColorController,
                      validator: (value) => validateEmptyField(value, S.of(context).errorPleaseSelectColor),
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(16),
                        hintText: S.of(context).hintEventColorPicker,
                        labelText: S.of(context).hintEventColorPicker,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                        ),
                        suffixIcon: context.read<CreateEventProvider>().eventColorController.text.isNotEmpty
                            ? Container(
                                width: 20,
                                height: 20,
                                margin: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: context
                                      .read<CreateEventProvider>()
                                      .hexToColor(context.read<CreateEventProvider>().eventColorController.text),
                                ),
                              )
                            : const AppImage.squareAsset(AppImages.color),
                      ),
                    ),
                    const Gap(24),
                    TextFormField(
                      // onTap: () => showDatePickerDialog(context).then((value) => context.read<CreateEventProvider>().selectDate(value)),
                      onTap: () {
                        context.read<CreateEventProvider>().onTapSelectDate();
                      },
                      readOnly: true,
                      controller: context.read<CreateEventProvider>().eventDateController,
                      validator: (value) => validateEmptyField(value, S.of(context).enterTheEventDate),
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(16),
                        labelText: S.of(context).eventDate,
                        hintText: S.of(context).eventDate,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                        ),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.all(16),
                          child: AppImage.squareAsset(
                            AppImages.calendar,
                            fit: BoxFit.fill,
                            size: 17,
                            color: context.colorScheme.surfaceVariant,
                          ),
                        ),
                      ),
                    ),
                    if ((context.read<CreateEventProvider>().eventDateTimeList).isNotEmpty) ...[
                      const Gap(4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () {
                              context.read<CreateEventProvider>().clearDates();
                            },
                            child: Text(
                              "clear date",
                              textAlign: TextAlign.center,
                              style: context.textTheme.headlineLarge?.copyWith(fontSize: 14, color: AppColor.error),
                            ),
                          ),
                        ],
                      ),
                      const Gap(16),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "select start and end time",
                              textAlign: TextAlign.center,
                              style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                      const Gap(16),
                    ],
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        EventDateTimeData selectDateTime = (context.read<CreateEventProvider>().eventDateTimeList)[index];
                        return Column(
                          children: [
                            /*const Divider(
                              color: AppColor.enable,
                              thickness: 0.5,
                            ),
                            const Gap(12),*/
                            /*Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    selectDateTime.date,
                                    style: context.textTheme.bodyLarge?.copyWith(fontSize: 14),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    context.read<CreateEventProvider>().showTimePickerDialog(
                                          context,
                                          selectedEventTime: selectDateTime.start ?? "",
                                          index: index,
                                        );
                                  },
                                  child: Text(
                                    (selectDateTime.start ?? "").isEmpty ? "start time" : getFormattedDate(selectDateTime.start ?? ""),
                                    textAlign: TextAlign.center,
                                    style: context.textTheme.bodyLarge?.copyWith(fontSize: 14),
                                  ),
                                ),
                                const Gap(8),
                                Text(
                                  "to",
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.bodyLarge?.copyWith(fontSize: 14),
                                ),
                                const Gap(8),
                                InkWell(
                                  onTap: () {
                                    context.read<CreateEventProvider>().showTimePickerDialog(
                                          context,
                                          selectedEventTime: selectDateTime.end ?? "",
                                          index: index,
                                          isFromStart: false,
                                        );
                                  },
                                  child: Text(
                                    (selectDateTime.end ?? "").isEmpty ? "end time" : getFormattedDate(selectDateTime.end ?? ""),
                                    textAlign: TextAlign.center,
                                    style: context.textTheme.bodyLarge?.copyWith(fontSize: 14),
                                  ),
                                )
                              ],
                            ),*/
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    selectDateTime.date,
                                    style: context.textTheme.bodyLarge?.copyWith(fontSize: 14),
                                  ),
                                ),
                                // const Spacer(),
                                InkWell(
                                  onTap: () {
                                    context.read<CreateEventProvider>().showTimePickerDialog(
                                          context,
                                          selectedEventTime: selectDateTime.start ?? "",
                                          index: index,
                                        );
                                  },
                                  child: getDateTimeBox(context,
                                      title: (selectDateTime.start ?? "").isEmpty
                                          ? "start time"
                                          : getFormattedDate(selectDateTime.start ?? "")),
                                ),
                                const Gap(4),
                                InkWell(
                                  onTap: () {
                                    context.read<CreateEventProvider>().showTimePickerDialog(
                                          context,
                                          selectedEventTime: selectDateTime.end ?? "",
                                          index: index,
                                          isFromStart: false,
                                        );
                                  },
                                  child: getDateTimeBox(
                                    context,
                                    title: (selectDateTime.end ?? "").isEmpty
                                        ? "end time"
                                        : getFormattedDate(selectDateTime.end ?? ""),
                                  ),
                                )
                              ],
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (context, index) => const Gap(8),
                      itemCount: (context.read<CreateEventProvider>().eventDateTimeList).length,
                    ),

                    //rsvp date

                    if (context.watch<CreateEventProvider>().selectedDateList.isNullOrNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: TextFormField(
                          onTap: () => context
                              .read<CreateEventProvider>()
                              .showDatePickerDialog(context)
                              .then((value) => context.read<CreateEventProvider>().selectDate(value)),
                          readOnly: true,
                          controller: context.read<CreateEventProvider>().rsvpDateController,
                          /*validator: (value){
                            *//*if(context.watch<CreateEventProvider>().activeEventStatus == ActiveEventStatus.onGoing.index){
                              return null;
                            }*//*
                            return validateEmptyField(value, 'enter rsvp date');
                          },*/
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.all(16),
                            hintText: "rsvp before",
                            labelText: "rsvp before",
                            hintStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant,
                            ),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(16),
                              child: AppImage.squareAsset(
                                AppImages.calendar,
                                fit: BoxFit.fill,
                                size: 17,
                                color: context.colorScheme.surfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      ),

                    /// Event TimePicker
                    /*const Gap(24),
                    TextFormField(
                      onTap: () => showTimePickerDialog(context).then(
                        (value) => context.read<CreateEventProvider>().selectTime(value),
                      ),
                      readOnly: true,
                      controller: context.read<CreateEventProvider>().eventTimeController,
                      validator: (value) => validateEmptyField(value, S.of(context).enterTheEventTime),
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(16),
                        hintText: S.of(context).hintTIme,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                        ),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: AppImage.squareAsset(
                            AppImages.time,
                            size: 18,
                            fit: BoxFit.contain,
                            color: context.colorScheme.surfaceVariant,
                          ),
                        ),
                      ),
                    ),*/
                    const Gap(24),
                    TextFormField(
                      controller: context.read<CreateEventProvider>().eventTotalGuestController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.current.errorEnterTheTotalNumberOfGuest;
                        } else if (int.parse(value) <= 0 ||
                            int.parse(value) > (context.read<CreateEventProvider>().eventLimitationData?.noOfGuest ?? 1)) {
                          return "number of guest less than ${context.read<CreateEventProvider>().eventLimitationData?.noOfGuest ?? 1} ";
                        }
                        return null;
                      },
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(16),
                        labelText: "total number of guests",
                        hintText: S.of(context).hintTotalNumberOfGuest,
                        hintStyle: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                        ),
                      ),
                    ),

                    /// Event Duration
                    ///
                    if (context.watch<CreateEventProvider>().selectedDateList.isNullOrNotEmpty && context.watch<CreateEventProvider>().visibilityList.isNullOrNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: DropdownButtonFormField<String>(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return S.of(context).errorPleaseSelectTheEventVisibility;
                            }
                            return null;
                          },
                          hint: Text(
                            // S.of(context).duration,
                            "event visibility",
                            style: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant,
                            ),
                          ),
                          style: context.textTheme.headlineLarge?.copyWith(
                            color: context.colorScheme.surfaceVariant,
                            fontSize: 16,
                          ),
                          icon: AppImage.squareAsset(
                            AppImages.iconsDownArrow,
                            color: context.colorScheme.surfaceVariant,
                            size: 10,
                          ),
                          // items: ['3 hour', '5 hour', '8 hour', '10 hour'].map(
                          items: context.watch<CreateEventProvider>().visibilityList.map(
                                (map) {
                              return DropdownMenuItem(
                                value: map,
                                child: Text(
                                  map,
                                  style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                ),
                              );
                            },
                          ).toList(),
                          onChanged: (String? val) => context.read<CreateEventProvider>().setSelectedDuration(val ?? ""),
                          value: context.watch<CreateEventProvider>().selectedDuration,
                          decoration: InputDecoration(
                              labelText: "event visibility"
                          ),
                        )
                      ),
                    const Gap(16),
                    CustomSwitchListTile(
                      label: context.read<CreateEventProvider>().privateSwitch
                          ? S.of(context).privateEvent
                          : S.of(context).btnPublicEvent,
                      onChanged: (bool value) {
                        context.read<CreateEventProvider>().onChangeSwitch("private", value);
                      },
                      value: context.watch<CreateEventProvider>().privateSwitch,
                    ),
                    /*if (context.watch<CreateEventProvider>().privateSwitch) ...[
                      const Gap(15),
                      CustomCheckBoxListTile(
                        label: S.of(context).linkList,
                        onChanged: (bool? value) {
                          context.read<CreateEventProvider>().onChangeCheckBox("linkList", value!);
                        },
                        value: context.watch<CreateEventProvider>().linkListCheckBox,
                      ),
                      const Gap(10),
                      CustomCheckBoxListTile(
                        label: S.of(context).followList,
                        onChanged: (bool? value) {
                          context.read<CreateEventProvider>().onChangeCheckBox("followList", value!);
                        },
                        value: context.watch<CreateEventProvider>().followListCheckBox,
                      ),
                    ],*/
                    const Gap(16),
                    CustomCheckBoxListTile(
                      label: "show guest list",
                      onChanged: (bool? value) {
                        context.read<CreateEventProvider>().onChangeCheckBox("guestListShow", value!);
                      },
                      value: context.watch<CreateEventProvider>().guestListShow,
                    ),
                    if (context.watch<CreateEventProvider>().selectedDateList != null &&
                        context.watch<CreateEventProvider>().selectedDateList!.length > 1)
                      Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: CustomCheckBoxListTile(
                          label: "per day check-in?",
                          onChanged: (bool? value) {
                            context.read<CreateEventProvider>().onChangeCheckBox("multiCheckInEnable", value!);
                          },
                          value: context.watch<CreateEventProvider>().isMultiCheckInEnable,
                        ),
                      ),

                    //if (context.watch<CreateEventProvider>().eventArgument == null) ...[
                    const Gap(10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "invite people (${context.read<CreateEventProvider>().invitePeopleId.length})",
                          style: context.textTheme.headlineLarge?.copyWith(
                            fontSize: 16, /*color: context.colorScheme.background*/
                          ),
                        ),
                        IconButton(
                          onPressed: () => context.read<CreateEventProvider>().invitePeople(),
                          icon: SvgPicture.asset(
                            AppImages.rightArrow,
                            height: 14,
                            width: 14,
                          ),
                        ),
                      ],
                    )
                  ],
                  //],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Material(
            color: AppColor.chatBackGround,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 24, end: 24, top: 6, bottom: 8),
              child: Row(
                children: [
                  if (context.read<CreateEventProvider>().eventArgument != null) ...[
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<CreateEventProvider>().onCancel();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFE4E4),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                        ),
                        child: Text(
                          "cancel event",
                          style: context.textTheme.headlineLarge?.copyWith(
                            fontSize: 16,
                            color: AppColor.darkRed,
                          ),
                        ),
                      ),
                    ),
                    const Gap(8),
                  ],
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<CreateEventProvider>().onCreateNext();
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                      ),
                      child: Text(
                          context.read<CreateEventProvider>().eventArgument == null
                              ? S.of(context).createEvent
                              : S.of(context).updateEvent,
                          style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  Widget postUploadView({required BuildContext context, List<MediaClass> mediaPath = const []}) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: context.watch<CreateEventProvider>().media.length !=
              context.watch<CreateEventProvider>().eventLimitationData?.noOfAttachment
          ? context.watch<CreateEventProvider>().media.length + 1
          : context.watch<CreateEventProvider>().media.length,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return index != context.watch<CreateEventProvider>().media.length
            ? GestureDetector(
                onTap: () {
                  openFile(mediaPath[index].imageOrVideoPath);
                },
                child: Stack(
                  children: [
                    AbsorbPointer(
                      absorbing: context.watch<CreateEventProvider>().eventArgument != null,
                      child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: context.colorScheme.surfaceVariant,
                            ),
                          ),
                          child: mediaPath[index].postUploadType == PostUploadType.image
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    File(mediaPath[index].imageOrVideoPath),
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : mediaPath[index].postUploadType == PostUploadType.video
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(9),
                                      child: Image.file(File(mediaPath[index].thumbnail!), fit: BoxFit.cover),
                                    )
                                  : mediaPath[index].postUploadType == PostUploadType.networkImage
                                      ? ClipRRect(
                                          borderRadius: BorderRadius.circular(9),
                                          child: Image.network(
                                              "${Singletons.I.environment.config.imageVideo}${mediaPath[index].imageOrVideoPath}",
                                              fit: BoxFit.cover),
                                        )
                                      : mediaPath[index].postUploadType == PostUploadType.networkVideo
                                          ? Image.network(
                                              "${Singletons.I.environment.config.videoThumbNail}${mediaPath[index].thumbnail}",
                                              fit: BoxFit.cover,
                                            )
                                          : const Center(
                                              child: AppImage.asset(AppImages.uploadImagePlaceholder),
                                            )),
                    ),
                    if (mediaPath[index].postUploadType.index == 1)
                      const Center(
                        child: CircleAvatar(
                          child: AppImage.asset(AppImages.playIcon),
                        ),
                      ),
                    GestureDetector(
                        onTap: () {
                          context.read<CreateEventProvider>().removeMedia(mediaPath[index]);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Align(
                            alignment: Alignment.topRight,
                            child: ClipOval(
                              child: Container(
                                color: context.colorScheme.onSecondary,
                                height: 18,
                                width: 18,
                                child: Icon(
                                  Icons.close,
                                  color: context.colorScheme.onPrimary,
                                  size: 14,
                                ),
                              ),
                            ),
                          ),
                        )),
                    /*Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () {
                          context.read<CreateEventProvider>().removeMedia(mediaPath[index]);
                        },
                        child: const AppImage.asset(AppImages.btnClose),
                      ),
                    ),*/
                  ],
                ),
              )
            : GestureDetector(
                onTap: () {
                  context.read<CreateEventProvider>().pickImageVideo();
                },
                child: Container(
                  height: 30,
                  width: 30,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: context.colorScheme.surfaceVariant),
                  ),
                  child: const AppImage.asset(
                    AppImages.uploadImagePlaceholder,
                  ),
                ),
              );
      },
    );
  }

  Widget getDateTimeBox(BuildContext context, {required String title}) {
    return Container(
      constraints: const BoxConstraints(minWidth: 100, minHeight: 32),
      //padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.colorScheme.surfaceVariant),
      ),
      child: Center(
        child: Text(
          title,
          style: context.textTheme.bodyLarge?.copyWith(fontSize: 14),
        ),
      ),
    );
  }
}
