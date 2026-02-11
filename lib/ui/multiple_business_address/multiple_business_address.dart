import 'dart:io';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/add_address/add_address_view.dart';
import 'package:beemz/ui/bulk_address/bulk_address_view.dart';
import 'package:beemz/ui/bulk_address/bulk_argument.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart' as mime;
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:excel_dart/excel_dart.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'dart:math' as math;

import 'business_address_map/business_map_view.dart';

part 'multiple_business_address_provider.dart';

class MultipleBusinessAddress extends StatefulWidget {
  const MultipleBusinessAddress({Key? key}) : super(key: key);

  static const String routeName = "/business_address_view";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as BusinessData?;
   // print("data is ${args?.toJson()}");
    return ChangeNotifierProvider(
      create: (context) => MultipleBusinessAddressProvider(context, args),
      child: const MultipleBusinessAddress(),
    );
  }

  @override
  State<MultipleBusinessAddress> createState() =>
      _MultipleBusinessAddressState();
}

class _MultipleBusinessAddressState extends State<MultipleBusinessAddress> {
  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<MultipleBusinessAddressProvider>(context);
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).decBusinessAddress),
        actions: [
          InkWell(
            onTap: () {
              context.read<MultipleBusinessAddressProvider>().changePrimaryAddress();
            },
            child:  AppImage.asset(AppImages.liveLocation,color: context.colorScheme.background,height: 24,),
          ),
          IconButton(
            onPressed: () {
              context.read<MultipleBusinessAddressProvider>().addNewAddress();
            },
            icon: const AppImage.asset(AppImages.addAddress),
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsetsDirectional.all(
          16
        ),
        child: Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  flex: 3,
                  child: TextFormField(
                    controller: initialState.searchController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    onChanged: context
                        .read<MultipleBusinessAddressProvider>()
                        .searchAddress,
                    decoration: InputDecoration(
                      prefixIcon: InkWell(
                        onTap: () {
                          context
                              .read<MultipleBusinessAddressProvider>()
                              .changeSearchMode();
                        },
                        child: IntrinsicHeight(
                          child: Container(
                            margin: const EdgeInsetsDirectional.only(end: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        context
                                            .watch<
                                                MultipleBusinessAddressProvider>()
                                            .searchMode,
                                        style: context.textTheme.labelLarge
                                            ?.copyWith(
                                                color: context
                                                    .colorScheme.onSecondary,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12),
                                      ),
                                      const Gap(10),
                                      const AppImage.asset(
                                          AppImages.iconsDownArrow,
                                          width: 10,
                                          height: 10),
                                    ],
                                  ),
                                ),
                                const VerticalDivider(
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 20),
                      hintText: S.of(context).searchHere,
                      hintStyle: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surfaceVariant,
                          fontWeight: FontWeight.w500,
                          fontSize: 12),
                    ),
                    textAlignVertical: TextAlignVertical.center,
                    style: context.textTheme.labelLarge?.copyWith(
                        color: context.colorScheme.onSecondary,
                        fontWeight: FontWeight.w500,
                        fontSize: 12),
                  ),
                ),
                const Gap(10),
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: context.colorScheme.surface,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: context.colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      context
                          .read<MultipleBusinessAddressProvider>()
                          .getAllAddresses(true);
                    },
                    child: Text(
                      S.of(context).search,
                      style: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.surface,
                          fontWeight: FontWeight.w600,
                          fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
            const Gap(20),
            /* ElevatedButton(
              style: ElevatedButton.styleFrom(
                  foregroundColor: context.colorScheme.primary, backgroundColor: context.colorScheme.primary.withOpacity(0.1), elevation: 1),
              onPressed: () {
                context.read<MultipleBusinessAddressProvider>().addNewAddress();
              },
              child: Text(S.of(context).addNewAddress),
            ),
            const Gap(20),*/
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        foregroundColor: context.colorScheme.primary,
                        backgroundColor:
                            context.colorScheme.primary.withOpacity(0.1),
                        elevation: 1),
                    onPressed: () {
                      context
                          .read<MultipleBusinessAddressProvider>()
                          .openExcelSheet();
                    },
                    child: Text(S.of(context).btnBulkUpload),
                  ),
                ),
                const Gap(10),
                InkWell(
                  onTap: () {
                    context
                        .read<MultipleBusinessAddressProvider>()
                        .onTapDownload();
                  },
                  child: Container(
                    height: 50,
                    width: 40,
                    decoration: BoxDecoration(
                        color: context.colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(5)),
                    child: const Icon(Icons.download),
                  ),
                ),
              ],
            ),
            const Gap(20),
            Expanded(
              flex: 3,
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: context
                    .watch<MultipleBusinessAddressProvider>()
                    .addressSearchList
                    .length,
                itemBuilder: (context, index) {
                  var address = context
                      .watch<MultipleBusinessAddressProvider>()
                      .addressSearchList[index];
                 // Log.success("Is Expanded ::- ${address.isExpanded}");
                  return Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: context.colorScheme.outline),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ExpansionTile(
                        collapsedBackgroundColor: context.colorScheme.surface,
                        backgroundColor: context.colorScheme.surface,
                        initiallyExpanded: false,
                        maintainState: false,
                        trailing: SizedBox(
                          height: 26,
                          width: 120,
                          child: Row(
                            children: [
                              if (!address.primaryAddress) ...[
                                InkWell(
                                  onTap: () {
                                    context
                                        .read<MultipleBusinessAddressProvider>()
                                        .deleteBulkAddress(address.id ?? "");
                                  },
                                  child: Container(
                                    height: 22,
                                    width: 22,
                                    decoration: BoxDecoration(
                                        color: AppColor.error,
                                        borderRadius: BorderRadius.circular(5)),
                                    padding: const EdgeInsetsDirectional.all(6),
                                    child: AppImage.squareAsset(
                                      AppImages.delete,
                                      size: 12,
                                      color: context.colorScheme.surface,
                                    ),
                                  ),
                                ),
                                const Gap(8),
                              ] else ...[
                                const SizedBox(
                                  height: 30,
                                  width: 30,
                                )
                              ],
                              InkWell(
                                onTap: () {
                                  //Log.debug(address.toJson());
                                  context
                                      .read<
                                      MultipleBusinessAddressProvider>()
                                      .updateAddress(address);
                                },
                                child: Container(
                                  height: 22,
                                  width: 22,
                                  padding: const EdgeInsetsDirectional.all(5),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      borderRadius: BorderRadius.circular(5)),
                                  child: const AppImage.asset(
                                    AppImages.editIcon,
                                    height: 10,
                                    width: 10,
                                  ),
                                ),
                              ),
                              const Gap(8),
                              InkWell(
                                onTap: () {
                                  context
                                      .read<
                                      MultipleBusinessAddressProvider>()
                                      .onTapOpenMap(
                                      address.location!.coordinates[1],
                                      address.location!.coordinates[0]);
                                },
                                child: const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: AppImage.asset(AppImages.track,
                                      fit: BoxFit.cover,
                                      height: 20,
                                      width: 20),
                                ),
                              ),
                              const Gap(8),
                              Container(
                                height: 22,
                                width: 22,
                                decoration: BoxDecoration(
                                    color: AppColor.trailingColor,
                                    borderRadius: BorderRadius.circular(5)),
                                padding: const EdgeInsetsDirectional.all(6),
                                child: AnimatedRotation(
                                    turns: !address.isExpanded ? .5 : 0,
                                    duration: const Duration(microseconds: 1),
                                    child: const AppImage.squareAsset(
                                        AppImages.iconsDownArrow,
                                        size: 12)),
                              ),
                            ],
                          ),
                        ),
                        onExpansionChanged: (value) {
                          setState(() {
                            address.isExpanded = value;
                          });
                        },
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /*Text("#${index + 1}"),
                            const Gap(10),*/
                            ClipOval(
                              child: AppImage.network(
                                "${Singletons.I.environment.config.imageUrl}${address.image}",
                                fit: BoxFit.cover,
                                radius: 8,
                                height: 60,
                                width: 60,
                                placeHolder: AppImages.placeholderSquare,
                              ),
                            ),
                            const Gap(10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppImage.asset(AppImages.bagIcon,
                                    fit: BoxFit.cover, height: 16, width: 16),
                                const Gap(7),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${address.businessName}",
                                        style: context.textTheme.labelLarge
                                            ?.copyWith(
                                                color: context
                                                    .colorScheme.onSecondary,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12),
                                      ),
                                      const Gap(5),
                                      if (!address.primaryAddress) ...{
                                        Text(
                                          "${address.businessLocationName}",
                                          style: context.textTheme.labelMedium
                                              ?.copyWith(
                                                  color: AppColor.primaryDark,
                                                  fontSize: 10),
                                          maxLines: 1,
                                        )
                                      } else ...{
                                        Text(
                                          S.of(context).primaryAddress,
                                          style: context.textTheme.labelMedium
                                              ?.copyWith(
                                                  color: context
                                                      .colorScheme.primary,
                                                  fontSize: 10),
                                        )
                                      },
                                    ],
                                  ),
                                )
                              ],
                            ),
                            const Gap(10),
                          ],
                        ),
                        tilePadding: const EdgeInsets.fromLTRB(15, 15, 15, 8),
                        subtitle: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppImage.asset(AppImages.locationBlack,
                                    fit: BoxFit.cover, height: 16, width: 16),
                                const Gap(7),
                                Flexible(
                                  child: Text(
                                    "${address.physicalAddress}",
                                    style: context.textTheme.labelLarge
                                        ?.copyWith(
                                            color:
                                                context.colorScheme.onSecondary,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12),
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        children: [
                          if (!address.primaryAddress)
                            BusinessAddressWidget(
                              image: AppImages.options,
                              title: "${address.description}",
                            ),
                          if (!address.primaryAddress) const Gap(10),
                          BusinessAddressWidget(
                            image: AppImages.emailBlack,
                            title: "${address.email}",
                          ),
                          const Gap(10),
                          BusinessAddressWidget(
                            image: AppImages.mobileBlack,
                            title: "${address.mobile}",
                          ),
                          const Gap(10),
                          /*const Divider(),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(15, 15, 15, 10),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text(S.of(context).latitude,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(color: context.colorScheme.onSecondary, fontWeight: FontWeight.w500, fontSize: 12)),
                                      const Gap(7),
                                      Text(
                                        address.location?.coordinates[1].toString() ?? "",
                                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 10),
                                      ),
                                    ],
                                  ),
                                ),
                                const Gap(20),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text(S.of(context).longitude,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(color: context.colorScheme.onSecondary, fontWeight: FontWeight.w500, fontSize: 12)),
                                      const Gap(7),
                                      Text(
                                        address.location?.coordinates[0].toString() ?? "",
                                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 10),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Divider(),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(15, 15, 15, 10),
                            child: Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(primary: const Color(0xFFFFDBDB), onPrimary: context.colorScheme.error),
                                    onPressed: () {
                                      context.read<MultipleBusinessAddressProvider>().deleteAddress(address.id ?? "");
                                    },
                                    child: const Text("Delete"),
                                  ),
                                ),
                                const Gap(20),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      context.read<MultipleBusinessAddressProvider>().navigateUser(address.location?.coordinates[1] ?? 0.0, address.location?.coordinates[0] ?? 0.0);
                                    },
                                    child: const Text("Navigate"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Gap(10),*/
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return const Gap(16);
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BusinessAddressWidget extends StatelessWidget {
  final String image;
  final String title;

  const BusinessAddressWidget(
      {Key? key, required this.title, required this.image})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppImage.asset(image, fit: BoxFit.cover, height: 16, width: 16),
          const Gap(7),
          Expanded(
            child: Text(
              title,
              style: context.textTheme.labelLarge?.copyWith(
                color: context.colorScheme.onSecondary,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
