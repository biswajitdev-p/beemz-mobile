import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/profile/profile_provider.dart';
import 'package:beemz/ui/profile/profile_view_.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class AccountView extends StatefulWidget {
  const AccountView({Key? key}) : super(key: key);

  static const String routeName = "/accounts_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProfileProvider(context),
      child: const AccountView(),
    );
  }

  @override
  State<AccountView> createState() => _AccountViewState();
}

class _AccountViewState extends State<AccountView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text("account"),
      ),
      body: CommonAuthView(
        child: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 14),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonProfileTile(
                  title: Singletons.I.pref.userData?.status == 0 ? S.of(context).titleActiveAccount : S.of(context).titleInactiveAccount,
                  image: AppImage.asset(
                    AppImages.createBusiness,
                    color: context.colorScheme.surface,
                  ),
                  onTap: () {
                    if (Singletons.I.pref.userData?.status == 0) {
                      context.read<ProfileProvider>().deleteAccount();
                    } else {
                      showDialog(
                          context: context,
                          builder: (_) {
                            return ChangeNotifierProvider<ProfileProvider>.value(
                              value: context.read<ProfileProvider>(),
                              child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: InActiveDialog()),
                            );
                          });
                    }
                  },
                  backgroundColor: const Color(0xFF404EFF),
                ),
                const Gap(14),
                !Singletons.I.pref.isBusinessSelect
                    ? CommonProfileTile(
                        title: S.of(context).deleteYourAccount,
                        image: AppImage.asset(
                          AppImages.deleteIcon,
                          color: context.colorScheme.surface,
                        ),
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (_) {
                                return ChangeNotifierProvider<ProfileProvider>.value(
                                  value: context.read<ProfileProvider>(),
                                  child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: DeleteAccount()),
                                );
                              });
                        },
                        backgroundColor: const Color(0xFFF152FF),
                      )
                    : CommonProfileTile(
                        title: S.of(context).deleteYourBusiness,
                        image: AppImage.asset(
                          AppImages.deleteIcon,
                          color: context.colorScheme.surface,
                        ),
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (_) {
                                return ChangeNotifierProvider<ProfileProvider>.value(
                                  value: context.read<ProfileProvider>(),
                                  child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: DeleteAccount()),
                                );
                              });
                        },
                        backgroundColor: const Color(0xFFF152FF),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
