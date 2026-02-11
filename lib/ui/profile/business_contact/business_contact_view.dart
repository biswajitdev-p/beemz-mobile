import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view_provider.dart';
import 'package:beemz/ui/contact/linked_contact/linked_contact_view.dart';
import 'package:beemz/ui/contact/request/request_view.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../contact/linked_contact/linked_contact_provider.dart';
import '../../event_ui/invite_people/invite_people_view.dart';

part 'business_contact_provider.dart';

class BusinessContactView extends StatefulWidget {
  const BusinessContactView({Key? key}) : super(key: key);

  static const String routeName = "/business_contact_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => BusinessContactProvider(context),
      child: const BusinessContactView(),
    );
  }

  @override
  State<BusinessContactView> createState() => _BusinessContactViewState();
}

class _BusinessContactViewState extends State<BusinessContactView> {
  @override
  Widget build(BuildContext context) {
    var initState = context.read<BusinessContactProvider>();
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleBusinessContacts),
      ),
      body: CommonAuthView(
        child: Padding(
          padding:
              const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonProfileTile(
                  title: S.of(context).businessFollowerList,
                  /*isPrefixRequired: false,
                  padding: const EdgeInsets.all(18),*/
                  image: AppImage.asset(
                    AppImages.businessLinkList,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context
                        .read<BusinessContactProvider>()
                        .openBusinessLinkList();
                  },
                  backgroundColor: const Color(0xFFF152FF),
                ),
                const Gap(14),
                CommonProfileTile(
                  title: S.of(context).employeeLinking,
                  /*isPrefixRequired: false,
                  padding: const EdgeInsets.all(18),*/
                  image: AppImage.asset(
                    AppImages.beemzContacts,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<BusinessContactProvider>().openBeemzContact();
                  },
                  backgroundColor: const Color(0xFFFF7302),
                ),
                /* const Gap(14),
                CommonProfileTile(
                  title: S.of(context).titleBusinessRequests,
                  */ /*isPrefixRequired: false,
                  padding: const EdgeInsets.all(18),*/ /*
                  image: AppImage.asset(
                    AppImages.businessRequest,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    context.read<BusinessContactProvider>().openBusinessRequestList();
                  },
                  backgroundColor: const Color(0xFF404EFF),
                ),*/
              ],
            ),
          ),
        ),
      ),
    );
  }
}
