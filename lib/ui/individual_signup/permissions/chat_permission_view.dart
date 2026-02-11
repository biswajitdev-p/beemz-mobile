import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/individual_signup/register_step_one_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';

class ChatPermissionView extends StatefulWidget {
  const ChatPermissionView({Key? key}) : super(key: key);

  static const String routeName = "chat_permission_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => IndividualRegisterProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const ChatPermissionView(),
    );
  }

  @override
  State<ChatPermissionView> createState() => _ChatPermissionViewState();
}

class _ChatPermissionViewState extends State<ChatPermissionView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).chatPermission),
      ),
      body: Consumer<IndividualRegisterProvider>(builder: (context, value, child) {
        return Container(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // const Gap(24),
                  // Text(
                  //   "Accept Messages",
                  //   style: context.textTheme.labelMedium
                  //       ?.copyWith(color: context.colorScheme.onSecondary, fontSize: 14),
                  // ),
                  value.permissionItemNew(value.acceptMessagesFromPublic,
                      title: S.of(context).acceptChatsFromPublicunknownUsers,
                      onChangeYes: (p0) => value.onChange("messageFromPublic", p0),
                      onChangeNo: (p0) => value.onChange("messageFromPublic", p0)),
                  const Gap(20),
                  value.permissionItemNew(value.acceptMessagesFromContactList,
                      title: S.of(context).acceptChatsFromNonlinkedUsersThatAreInYourPhone,
                      onChangeYes: (p0) => value.onChange("messageFromContact", p0),
                      onChangeNo: (p0) => value.onChange("messageFromContact", p0)),
                  /*const Gap(20),
                  value.permissionItemNew(value.acceptMessagesFromAdvertisements,
                      title: S.of(context).acceptAllMarketingAnd3rdPartyAdvertisements,
                      onChangeYes: (p0) => value.onChange("messageFromThirdParty", p0),
                      onChangeNo: (p0) => value.onChange("messageFromThirdParty", p0)),*/
                ],
              ),
            ));
      }),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
            padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
            child: SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  context.read<IndividualRegisterProvider>().completeProfile();
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                ),
                child: Text(S.of(context).btnSaveChanges, style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
              ),
            )),
      ),
    );
  }
}
