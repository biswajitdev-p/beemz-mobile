import 'dart:convert';
import 'dart:io';

import 'package:beemz/common/customCheckBoxListTile.dart';
import 'package:beemz/common/customSwitchListTile.dart';
import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/image_picker.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:layout/layout.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:video_compress_v2/video_compress_v2.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

part 'create_post_provider.dart';

class CreatePost extends StatefulWidget {
  const CreatePost({Key? key}) : super(key: key);
  static const String routeName = "/createPost";

  static Widget builder(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as SocialsData?;
    return ChangeNotifierProvider(
      create: (context) => PostProvider(context, argument: args),
      child: const CreatePost(),
    );
  }

  @override
  State<CreatePost> createState() => _CreatePostState();
}

class _CreatePostState extends State<CreatePost> {
  @override
   bool _buttonEnabled = false;
  Widget build(BuildContext context) {
    var initialState = context.read<PostProvider>();
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          context.read<PostProvider>().argument != null
              ? S.of(context).updatePost
              : S.of(context).createPost,
        ),
      ),
      body: GestureDetector(
        onTap: () => context.hideKeyboard(),
        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsetsDirectional.only(start: 24, end: 24, top: 30),
            child: Form(
              key: context.read<PostProvider>().formKey,
              child: Column(
                children: [
                  CommonDropDownField(
                    hasIcon: context.read<PostProvider>().argument != null
                        ? false
                        : true,
                    enabled: context.read<PostProvider>().argument != null
                        ? false
                        : true,
                    value: context.watch<PostProvider>().selectedType,
                    items: [
                      DropDownItem(label: "personal", value: "0"),
                      if (((Singletons.I.pref.businessData != null &&
                                  (Singletons.I.pref.businessData?.isApprove ??
                                          0) ==
                                      1) &&
                              (!(Singletons.I.pref.userData?.businessId ?? "")
                                      .isNullOrEmpty ||
                                  !(Singletons.I.pref.businessData?.id ?? "")
                                      .isNullOrEmpty)) &&
                          Singletons.I.pref.businessData?.isDeleted != 1)
                        DropDownItem(
                            label: (Singletons.I.pref.userData?.businessId ??
                                        "")
                                    .isNullOrEmpty
                                ? Singletons.I.pref.businessData?.name ?? ""
                                : Singletons.I.pref.userData?.businessName ??
                                    "",
                            value: "1"),
                    ],
                    onChanged: (value) {
                      context.read<PostProvider>().selectType(value);
                    },
                  ),
                  const Gap(14),
                  TextFormField(
                    controller: context.read<PostProvider>().titleController,
                    maxLength: initialState.feedLimitation?.limitForTitle,
                    decoration: InputDecoration(
                      hintText: S.of(context).title,
                      helperStyle: context.textTheme.bodyMedium
                          ?.copyWith(color: context.colorScheme.surfaceVariant),
                    ),
                    /* validator: (value) =>
                        validateEmptyField(value, S
                            .of(context)
                            .title),*/
                  ),
                  const Gap(14),
                  /*SizedBox(
                    height: context.read<PostProvider>().getGridHeight(),
                    width: double.infinity,
                    child: postUploadView(
                        mediaPath: context.watch<PostProvider>().media,
                        arg: context.watch<PostProvider>().argument,
                        context: context,
                        initialState: initialState),
                  ),*/
                  postUploadView(
                      mediaPath: context.watch<PostProvider>().media,
                      arg: context.watch<PostProvider>().argument,
                      context: context,
                      initialState: initialState),
                  const Gap(20),
                  TextFormField(
                    maxLength: initialState.feedLimitation?.limitForDiscription,
                    maxLines: 5,
                    controller:
                        context.read<PostProvider>().descriptionController,
                    decoration: InputDecoration(
                      hintText: S.of(context).addText,
                      helperStyle: context.textTheme.bodyMedium
                          ?.copyWith(color: context.colorScheme.surfaceVariant),
                    ),
                    /*validator: (value) =>
                        validateEmptyField(value, S
                            .of(context)
                            .description),*/
                  ),
                  const Gap(20),
                  CustomSwitchListTile(
                    label: S.of(context).postLocation,
                    onChanged: (bool value) {
                      context
                          .read<PostProvider>()
                          .onChangeSwitch("postLocation", value);
                    },
                    value: context.watch<PostProvider>().postLocationSwitch,
                  ),
                  if (context.watch<PostProvider>().postLocationSwitch) ...[
                    const Gap(20),
                    // if (!(Singletons.I.pref.userData?.permissions?.location.notShared ?? false) &&
                    //     !(Singletons.I.pref.userData?.permissions?.location.whileUsingApp ?? false)) ...[
                    TextFormField(
                      maxLines: 2,
                      minLines: 1,
                      readOnly: true,
                      controller:
                          context.read<PostProvider>().addressController,
                      validator: validateAddress,
                      decoration: InputDecoration(
                        hintText: S.of(context).decAddress,
                        helperStyle: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.surfaceVariant),
                      ),
                      // validator: (value) => validateEmptyField(value, "address"),
                    ),
                    const Gap(20),
                    // ],
                    OutlinedButton(
                      onPressed: () {
                        context.read<PostProvider>().openMap();
                      },
                      style: ButtonStyle(
                        shape: MaterialStateProperty.all(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0))),
                      ),
                      child: Text(
                        S.of(context).btnTemporaryAddressFromMap,
                        style: context.textTheme.titleMedium?.copyWith(
                            color: context.colorScheme.primary, fontSize: 15),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                  const Gap(20),
                  CustomSwitchListTile(
                    label: S.of(context).comment,
                    onChanged: (bool value) {
                      context
                          .read<PostProvider>()
                          .onChangeSwitch("comment", value);
                    },
                    value: context.watch<PostProvider>().commentSwitch,
                  ),
                  const Gap(20),
                  Divider(
                      height: 1,
                      color:
                          context.colorScheme.surfaceVariant.withOpacity(0.2)),
                  const Gap(21),
                  CustomSwitchListTile(
                    label:
                        "${context.watch<PostProvider>().privateSwitch ? "private" : "public"} post",
                    onChanged: (bool value) {
                      context
                          .read<PostProvider>()
                          .onChangeSwitch("private", value);
                    },
                    value: context.watch<PostProvider>().privateSwitch,
                  ),
                  if (context.watch<PostProvider>().privateSwitch) ...[
                    if (context.watch<PostProvider>().selectedType == "0") ...[
                      const Gap(15),
                      CustomCheckBoxListTile(
                        label: S.of(context).linkList,
                        onChanged: (bool? value) {
                          context
                              .read<PostProvider>()
                              .onChangeCheckBox("linkList", value!);
                        },
                        value: context.watch<PostProvider>().linkListCheckBox,
                      ),
                      const Gap(10),
                      CustomCheckBoxListTile(
                        label: S.of(context).followList,
                        onChanged: (bool? value) {
                          context
                              .read<PostProvider>()
                              .onChangeCheckBox("followList", value!);
                        },
                        value: context.watch<PostProvider>().followListCheckBox,
                      ),
                    ],
                  ],
                  if (context.watch<PostProvider>().media.isNotEmpty) ...[
                    const Gap(20),
                    Divider(
                        height: 1,
                        color: context.colorScheme.surfaceVariant
                            .withOpacity(0.2)),
                    const Gap(21),
                    AbsorbPointer(
                      absorbing: context.watch<PostProvider>().argument != null,
                      child: CustomSwitchListTile(
                          // label: S.of(context).deletePostInstruction,
                          label: S.of(context).deletePostInstruction(
                              context.watch<PostProvider>().selectedType != "0"
                                  ? Singletons.I.pref.limitationData
                                          ?.businessFeed?.autoDeleteAfter ??
                                      ""
                                  : Singletons.I.pref.limitationData
                                          ?.personalFeed?.autoDeleteAfter ??
                                      ""),
                          onChanged: (bool? value) {
                            context
                                .read<PostProvider>()
                                .onChangeCheckBox("deleteAutomatic", value!);
                          },
                          value:
                              context.watch<PostProvider>().deleteAutoCheckBox),
                    ),
                    const Gap(20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      color: AppColor.lightGrey,
                      alignment: Alignment.center,
                      child: Text(
                        S.of(context).systemDeleteInfo(
                            context.watch<PostProvider>().selectedType != "0"
                                ? Singletons.I.pref.limitationData?.businessFeed
                                        ?.systemMayDeleteAfter ??
                                    ""
                                : Singletons.I.pref.limitationData?.personalFeed
                                        ?.systemMayDeleteAfter ??
                                    ""),
                        style: context.textTheme.labelMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  ]
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Material(
          color: context.colorScheme.background,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
                start: 24, end: 24, top: 30, bottom: 12),
            child: ElevatedButton(
              onPressed: () {
               
                if (!_buttonEnabled) {
                          setState(() {
                            _buttonEnabled = true;
                          });
            
                context.read<PostProvider>().checkFieldValue();
                // Future.delayed(const Duration(milliseconds: 2000), () {
                //   setState(() {
                //     _buttonEnabled = false;
                //   });
                // });
              }
         
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
              ),
              child: Text(
                  context.read<PostProvider>().argument != null
                      ? S.of(context).updatePost
                      : S.of(context).createPost,
                  style: context.textTheme.headlineLarge?.copyWith(
                      fontSize: 16, color: context.colorScheme.surface)),
            ),
          ),
        ),
      ),
    
    
    );
  }

  Widget postUploadView(
      {required BuildContext context,
      List<MediaClass> mediaPath = const [],
      SocialsData? arg,
      required PostProvider initialState}) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: context.watch<PostProvider>().media.length !=
              initialState.feedLimitation?.noOfAttachment
          ? context.watch<PostProvider>().media.length + 1
          : context.watch<PostProvider>().media.length,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
      itemBuilder: (context, index) {
        return index != context.watch<PostProvider>().media.length
            ? GestureDetector(
                onTap: () {
                  openFile(mediaPath[index].imageOrVideoPath);
                },
                child: Stack(
                  children: [
                    Container(
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: context.colorScheme.surfaceVariant),
                      ),
                      child: InkWell(
                        onTap: () {
                          if (mediaPath[index].postUploadType ==
                              PostUploadType.networkImage) {
                            context.read<PostProvider>().openNetworkImage(
                                mediaPath[index].imageOrVideoPath);
                          }
                        },
                        child: Container(
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: context.colorScheme.surfaceVariant),
                          ),
                          child: context
                              .read<PostProvider>()
                              .loadImage(mediaPath[index]),
                        ),
                      ),
                    ),
                    if (mediaPath[index].postUploadType.index == 1)
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.colorScheme.primary,
                          ),
                          child: const AppImage.asset(AppImages.playIcon),
                        ),
                      ),
                    GestureDetector(
                        onTap: () {
                          context.read<PostProvider>().removeMedia(index);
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
                  ],
                ),
              )
            : GestureDetector(
                onTap: () {
                  context.read<PostProvider>().pickImageVideo();
                },
                child: Container(
                  height: 30,
                  width: 30,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: context.colorScheme.surfaceVariant),
                  ),
                  child: const AppImage.asset(
                    AppImages.uploadImagePlaceholder,
                  ),
                ),
              );
      },
    );
  }
}
