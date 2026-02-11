import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import 'other_provider.dart';

class OtherView extends StatefulWidget {
  const OtherView({Key? key}) : super(key: key);

  static const String routeName = "/other_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OtherProvider(context),
      child: const OtherView(),
    );
  }

  @override
  State<OtherView> createState() => _OtherViewState();
}

class _OtherViewState extends State<OtherView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          S.of(context).titleOther,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: context.read<OtherProvider>().profileType == 1
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(30),
                    Text(S.of(context).titleUserTrustLevel,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 16)),
                    const Gap(8),
                    Text(
                        "${context.watch<OtherProvider>().currentTrustLevel}/${context.read<OtherProvider>().totalTrustLevel}",
                        style: context.textTheme.titleMedium
                            ?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 16)),
                    const Gap(24),
                    Text(S.of(context).titleUserTravelLog,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 16)),
                    const Gap(8),
                    Text(context.watch<OtherProvider>().travelVlogDetails,
                        style: context.textTheme.titleMedium
                            ?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 16)),
                    const Gap(24),
                    Text(S.of(context).titleBusinessEmployedAt,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 16)),
                    const Gap(8),
                    Text(context.watch<OtherProvider>().businessName,
                        style: context.textTheme.titleMedium
                            ?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 16)),
                    const Gap(24),
                    Text(S.of(context).titlePostion,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 16)),
                    const Gap(8),
                    Text(context.watch<OtherProvider>().businessPosition,
                        style: context.textTheme.titleMedium
                            ?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 16)),
                    const Gap(24),
                    Text(S.of(context).titleCreaditWalletAccount,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 16)),
                    const Gap(8),
                    Text("Balance : ${context.watch<OtherProvider>().balance}",
                        style: context.textTheme.titleMedium
                            ?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 16)),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(30),
                    Text(S.of(context).titleLocations,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 16)),
                    const Gap(20),
                    ListView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return AddressItem(address: context.watch<OtherProvider>().addressList[index]);
                      },
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: context.watch<OtherProvider>().addressList.length,
                    ),
                    const Gap(20),
                    Text(S.of(context).titleUserTrustLevel,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 16)),
                    const Gap(8),
                    Text(
                        "${context.watch<OtherProvider>().currentTrustLevel}/${context.read<OtherProvider>().totalTrustLevel}",
                        style: context.textTheme.titleMedium
                            ?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 16)),
                    const Gap(24),
                    Text(S.of(context).titleCreaditWalletAccount,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 16)),
                    const Gap(8),
                    Text("Balance : ${context.watch<OtherProvider>().balance}",
                        style: context.textTheme.titleMedium
                            ?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 16)),
                  ],
                ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
            padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
            child: SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                ),
                child: Text(S.of(context).btnGetStarted,
                    style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
              ),
            )),
      ),
    );
  }
}

class AddressItem extends StatelessWidget {
  final String address;

  const AddressItem({required this.address, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppImage.asset(
            AppImages.location,
            height: 25,
            width: 25,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                textAlign: TextAlign.start,
                "148 Illinois Avenue \nPortland, OR 97205",
                style:
                    context.textTheme.titleLarge?.copyWith(color: context.colorScheme.onSurfaceVariant, fontSize: 12),
              ),
            ),
          )
        ],
      ),
    );
  }
}
