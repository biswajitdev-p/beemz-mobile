import 'package:beemz/ui/success/profile_success_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import '../../generated/l10n.dart';

part 'select_contact_provider.dart';

class SelectContactView extends StatefulWidget {
  const SelectContactView({Key? key}) : super(key: key);

  static const String routeName = "select_contact_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SelectContactProvider(context),
      child: const SelectContactView(),
    );
  }

  @override
  State<SelectContactView> createState() => _SelectContactViewState();
}

class _SelectContactViewState extends State<SelectContactView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: Text(
        S.of(context).selectCont,
      ),),
      body: Consumer<SelectContactProvider>(
        builder: (context, value, child) => ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 12),
          separatorBuilder: (context, index) => const Gap(2),
          itemCount: value.contactList.length,
          itemBuilder: (context, index) {
            var data = value.contactList[index];
            return ListTile(
              horizontalTitleGap: 12,
              leading: CircleAvatar(
                radius: 24,
                backgroundImage: AssetImage(data.profileImage),
              ),
              title: Text(
                data.userName,
                style: context.textTheme.displayMedium,
              ),
              subtitle: Text(
                data.statusLine,
                style: context.textTheme.bodyMedium?.copyWith(color: context.colorScheme.surfaceVariant),
              ),
              trailing: AppImage.squareAsset(
                data.isSelected
                    ? AppImages.selectedRadioButton
                    : AppImages.unselectedRadioButton,
              ),
              onTap: () {
                context.read<SelectContactProvider>().selectContact(index);
              },
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
            left: 20, right: 20, bottom: context.bottomPadding + 8),
        child: ElevatedButton(
          onPressed: () {
            context.read<SelectContactProvider>().onCompleteProfile();
          },
          child: Text(
            S.of(context).btnCompleteProfile,
          ),
        ),
      ),
    );
  }
}
