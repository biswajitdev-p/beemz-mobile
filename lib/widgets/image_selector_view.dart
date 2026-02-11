import 'package:flutter/material.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class ImageSelector extends StatelessWidget {
  final VoidCallback camera;
  final VoidCallback gallery;

  const ImageSelector({required this.camera, required this.gallery, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        CommonView(
          onTap: gallery,
          title: "Gallery",
          icon: AppImages.gallery,
        ),
        CommonView(
          onTap: camera,
          title: "Camera",
          icon: AppImages.camera,
        ),
      ],
    );
  }
}

class CommonView extends StatelessWidget {
  final VoidCallback onTap;
  final String icon;
  final String title;

  const CommonView({Key? key, required this.icon, required this.onTap, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: CircleAvatar(
            radius: 30,
            backgroundColor: AppColor.grey,
            child: AppImage.asset(
              icon,
              color: AppColor.grey,
            ),
          ),
        ),
        const Gap(8),
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColor.grey, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
