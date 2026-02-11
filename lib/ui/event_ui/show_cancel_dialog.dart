import 'package:beemz/l10n/l10n.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class CancelDialog extends StatelessWidget {
  final GlobalKey? formKey;
  final TextEditingController reasonController;
  final VoidCallback onCancelPress;
  final EventModel? eventModel;

  const CancelDialog({Key? key,this.formKey, required this.reasonController, required this.onCancelPress, this.eventModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.only(
        left: 24,
        right: 24,
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          left: 24,
          right: 24,
          top: 31,
          bottom: 26,
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).reasonForCancellation,
                style: context.textTheme.headlineLarge?.copyWith(
                  fontSize: 16,
                ),
              ),
              const Gap(20),
              TextFormField(
                controller:reasonController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "enter the reason";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: S.of(context).writeReason,
                  hintStyle: context.textTheme.labelLarge?.copyWith(
                    decoration: TextDecoration.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
              const Gap(31),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: AppColor.lightCard,
                      ),
                      child: FittedBox(
                        child: Text(
                          S.of(context).cancel,
                          style: context.textTheme.headlineLarge?.copyWith(
                            color: context.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Gap(16),
                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                      onPressed: onCancelPress,
                      child: FittedBox(
                        fit: BoxFit.fill,
                        child: Text(
                          S.of(context).ok,
                          style: context.textTheme.headlineLarge?.copyWith(
                            color: context.colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
