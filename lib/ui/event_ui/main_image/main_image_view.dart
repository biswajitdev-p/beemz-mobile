import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../../generated/l10n.dart';

part 'main_image_provider.dart';

class MainImageView extends StatefulWidget {
  const MainImageView({Key? key}) : super(key: key);

  static const String routeName = "main_image_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MainImageProvider(context),
      child: const MainImageView(),
    );
  }

  @override
  State<MainImageView> createState() => _MainImageViewState();
}

class _MainImageViewState extends State<MainImageView> {
  @override
  Widget build(BuildContext context) {
    var read = context.read<MainImageProvider>();
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).mainImage),
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemCount: context.watch<MainImageProvider>().mainImagesList.length,
        itemBuilder: (context, index) {
          var mainImage = context.watch<MainImageProvider>().mainImagesList[index];
          return MainImagesData(mainImage: mainImage);
        },
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.only(left: 24, right: 24, bottom: context.bottomPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).selectMainImageForEvent,
                style: context.textTheme.labelMedium?.copyWith(
                  fontSize: 14,
                  letterSpacing: 0.5,
                ),
              ),
              const Gap(20),
              ElevatedButton(
                onPressed: () {},
                child: Text(
                  S.of(context).btnDone,
                  style: context.textTheme.headlineLarge?.copyWith(
                    fontSize: 16,
                    color: context.colorScheme.onPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MainImagesData extends StatelessWidget {
  final MainImages mainImage;

  const MainImagesData({Key? key, required this.mainImage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        print("clicked");
      },
      child: Container(
        alignment: Alignment.topRight,
        padding: const EdgeInsets.all(4),
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(mainImage.image),
            fit: BoxFit.cover,
          ),
        ),
        child: mainImage.radioImage.isNullOrEmpty
            ? const SizedBox()
            : AppImage.squareAsset(
                mainImage.radioImage ?? "",
                color: context.colorScheme.primary,
              ),
      ),
    );
  }
}
