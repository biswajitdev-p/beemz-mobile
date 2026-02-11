import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:layout/layout.dart';

class ImagePickerSheet extends StatelessWidget {
  final bool hasRemoveOption;
  final VoidCallback? onRemove;

  const ImagePickerSheet({Key? key, this.hasRemoveOption = false, this.onRemove}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const ListTile(
          title: Center(child: Text('Select Image Source')),
        ),
        const Gap(8),
        ListTile(
          onTap: () => Navigator.of(context).pop(ImageSource.gallery),
          title: const Text('Gallery'),
          leading: Icon(Icons.photo, color: context.colorScheme.onBackground),
          horizontalTitleGap: 0,
        ),
        ListTile(
          onTap: () => Navigator.of(context).pop(ImageSource.camera),
          title: const Text('Camera'),
          leading: Icon(Icons.camera, color: context.colorScheme.onBackground),
          horizontalTitleGap: 0,
        ),
        if (hasRemoveOption)
          ListTile(
            onTap: () {
              Navigator.of(context).pop();
              onRemove?.call();
            },
            title: const Text('Remove'),
            leading: Icon(Icons.close, color: context.colorScheme.onBackground),
            horizontalTitleGap: 0,
          ),
        InkWell(
          onTap: Navigator.of(context).pop,
          splashColor: context.colorScheme.error.withOpacity(0.1),
          highlightColor: context.colorScheme.error.withOpacity(0.05),
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Cancel',
              style: context.theme.textTheme.labelLarge
                  ?.copyWith(color: context.colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Gap(context.bottomPadding),
      ],
    );
  }
}
