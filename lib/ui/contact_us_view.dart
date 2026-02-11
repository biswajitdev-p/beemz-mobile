import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';

part 'contact_us_provider.dart';

class ContactUsView extends StatefulWidget {
  const ContactUsView({Key? key}) : super(key: key);

  static const String routeName = "/contact_us_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ContactUsProvider(context),
      child: const ContactUsView(),
    );
  }

  @override
  State<ContactUsView> createState() => _ContactUsViewState();
}

class _ContactUsViewState extends State<ContactUsView> {
  @override
  Widget build(BuildContext context) {
    return CommonAuthView(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CommonAppBar(
          title: Text(S.of(context).titleContactUs),
        ),
        body: Container(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Form(
              key: context.read<ContactUsProvider>().formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.of(context).name,
                    style: context.textTheme.headlineLarge,
                  ),
                  const Gap(12),
                  TextFormField(
                    controller: context.read<ContactUsProvider>().nameController,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp("[0-9a-zA-Z]")),
                    ],
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      hintText: S.of(context).hintName,
                    ),
                    maxLines: 1,
                    validator: validateName,
                  ),
                  const Gap(16),
                  Text(
                    S.of(context).email,
                    style: context.textTheme.headlineLarge,
                  ),
                  const Gap(12),
                  TextFormField(
                    controller: context.read<ContactUsProvider>().emailController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: S.of(context).hintEnterEmail,
                    ),
                    maxLines: 1,
                    validator: validateEmail,
                  ),
                  const Gap(16),
                  Text(
                    S.of(context).subject,
                    style: context.textTheme.headlineLarge,
                  ),
                  const Gap(12),
                  TextFormField(
                    controller: context.read<ContactUsProvider>().subjectController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: S.of(context).hintSubject,
                    ),
                    maxLines: 1,
                    validator: validateSubject,
                  ),
                  const Gap(16),
                  Text(
                    "message",
                    style: context.textTheme.headlineLarge,
                  ),
                  const Gap(12),
                  TextFormField(
                    controller: context.read<ContactUsProvider>().messageController,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: S.of(context).writeAMessage,
                    ),
                    maxLines: 5,
                    validator: validateMessage,
                    minLines: 5,
                  ),
                  const Gap(16),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Padding(
            padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
            child: ElevatedButton(
              onPressed: () {
                context.read<ContactUsProvider>().submitData();
              },
              /*style: ElevatedButton.styleFrom(
                backgroundColor: context.colorScheme.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
              ),*/
              child: Text(S.of(context).btnSubmit,
                  style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.background)),
            ),
          ),
        ),
      ),
    );
  }
}
