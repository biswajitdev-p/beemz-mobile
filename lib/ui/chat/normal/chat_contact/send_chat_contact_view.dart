import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
part 'send_chat_contact_provider.dart';

class SendChatContactView extends StatefulWidget {
  const SendChatContactView({Key? key}) : super(key: key);

  static const String routeName = "/send_chat_contact_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SendChatContactProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode)),
      child: const SendChatContactView(),
    );
  }

  @override
  State<SendChatContactView> createState() => _SendChatContactViewState();
}

class _SendChatContactViewState extends State<SendChatContactView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).sendContact),
        actions: [
          if(context.read<SendChatContactProvider>().selectedIndex != -1)...[
            InkWell(
              onTap: () {
                context.read<SendChatContactProvider>().sendSelectedContact();
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  S.of(context).send,
                  style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.background, fontSize: 16),
                ),
              ),
            ),
          ],
        ],
      ),
      body: Column(
        children: [
          const Gap(16),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
            child: TextField(
              controller: context.watch<SendChatContactProvider>().searchController,
              textInputAction: TextInputAction.search,
              onChanged: context.read<SendChatContactProvider>().searchPhoneContact,
              decoration: InputDecoration(
                hintText: S.of(context).hintSearch,
                contentPadding: EdgeInsetsDirectional.zero,
                prefixIcon: const AppImage.asset(
                  AppImages.search,
                  height: 2,
                  width: 2,
                ),
              ),
            ),
          ),
          Expanded(child: context.watch<SendChatContactProvider>().beemzSearchList.isNotEmpty
              ? ListView.separated(
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              var contactUserData = context.watch<SendChatContactProvider>().beemzSearchList[index];
              return ListTile(
                horizontalTitleGap: 12,
                onTap: () {
                  context.read<SendChatContactProvider>().selectContact(index);
                },
                leading: AppImage.circleNetwork(
                  contactUserData.permissions?.visibility.picture ?? true
                      ? Singletons.I.environment.config.imageUrl + (contactUserData.image ?? "")
                      : "",
                  size: 46,
                  fit: BoxFit.fill,
                  placeHolder: AppImages.userProfilePlaceHolder,
                ),
                title: Text(
                  contactUserData.name,
                  style:
                  context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contactUserData.mobile,
                      style: context.textTheme.bodyMedium?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: context.colorScheme.surfaceVariant,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                trailing: SvgPicture.asset(
                  (contactUserData.isSelected ? AppImages.selectedProfile : AppImages.unSelectProfile),
                ),
              );
            },
            separatorBuilder: (context, index) => const Gap(0),
            itemCount: context.watch<SendChatContactProvider>().beemzSearchList.length,
          )
              : Center(
            child: Text(
              S.of(context).noContactFound,
              style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
            ),
          ),),
        ],
      ),
    );
  }
}
