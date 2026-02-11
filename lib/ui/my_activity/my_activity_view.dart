import 'dart:async';
import 'dart:convert';
import 'dart:typed_data' as td;
import 'dart:ui' as ui;
import 'dart:ui';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/home/home_page_view.dart';
import 'package:beemz/ui/home/trackTraceModel.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/custom_info_window.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_cluster_manager/google_maps_cluster_manager.dart' as cm;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'my_activity_provider.dart';

class MyActivityView extends StatefulWidget {
  const MyActivityView({Key? key}) : super(key: key);

  static const String routeName = "/activity_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as TrackTrace;
  //  Log.debug("userId  :: ${argument.userId}");
    return ChangeNotifierProvider(
      create: (context) => MyActivityProvider(context, argument),
      child: const MyActivityView(),
    );
  }

  @override
  State<MyActivityView> createState() => _MyActivityViewState();
}

class _MyActivityViewState extends State<MyActivityView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(context.read<MyActivityProvider>().trackTrace?.name ??
            S.of(context).myLocationLog),
      ),
      body: Consumer<MyActivityProvider>(
        builder: (context, value, child) {
          return value.myData.isNotEmpty
              ? ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    var activity = value.myData[index];

                    return InkWell(
                      onTap: () {
                        context
                            .read<MyActivityProvider>()
                            .onTapDirection(index);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            value.myData.keys.toList()[index],
                            style: context.textTheme.labelMedium!
                                .copyWith(fontSize: 16),
                          ),
                          AppImage.asset(
                            AppImages.traceNavigator,
                            color: context.colorScheme.primary,
                          )
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Column(
                      children: [
                        const Gap(10),
                        Divider(
                          color: context.colorScheme.outline,
                        ),
                        const Gap(10),
                      ],
                    );
                  },
                  padding: const EdgeInsetsDirectional.only(
                      start: 12, end: 12, bottom: 12, top: 12),
                  itemCount: value.myData.length)
              : Center(
                  child: Text(
                    S.of(context).noLocationData,
                    style: context.textTheme.displayLarge
                        ?.copyWith(color: context.colorScheme.primary),
                  ),
                );
        },
      ),
      floatingActionButton: context
              .watch<MyActivityProvider>()
              .myData
              .isNotEmpty
          ? SizedBox(
              width: 160,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colorScheme.onBackground,
                  minimumSize: const Size(200, 50),
                ),
                onPressed: () {
                  context.read<MyActivityProvider>().onTapShowAllDirection();
                },
                child: Text(S.of(context).showOnMap,
                    style: context.textTheme.labelMedium?.copyWith(
                        fontSize: 14, color: context.colorScheme.surface)),
              ),
            )
          : const SizedBox.shrink(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
          child: Opacity(
            opacity: 1,
            child: BottomAppBar(
              child: Padding(
                  padding: EdgeInsets.only(
                      left: 15, right: 15, bottom: context.bottomInset + 8),
                  child: Text(
                    "note: ${S.of(context).descLocationGet}",
                    style: context.textTheme.displayMedium,
                  )),
            ),
          ),
        ),
      ),
    );
  }
}
