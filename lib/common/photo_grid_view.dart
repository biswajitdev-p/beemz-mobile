import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class PhotoGridView extends StatefulWidget {
  final List<PhotosVideoData> photo;

  const PhotoGridView(this.photo, {super.key});

  @override
  State<PhotoGridView> createState() => _PhotoGridViewState();
}

class _PhotoGridViewState extends State<PhotoGridView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(context.l10n.photos),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(14.0, 14.0, 16.0, 0),
        child: commonPhotosVideoView(
          context: context,
          photosVideosList: widget.photo,
        ),
        /*GridView.builder(
          itemCount: widget.photo.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          OpenImage(userImage: widget.photo[index].image ?? ""),
                    ));
              },
              child: Container(
                height: 100,
                width: 100,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: context.colorScheme.surfaceVariant),
                ),
                child: AppImage.squareNetwork(
                  "${Singletons.I.environment.config.imageUrl}${widget.photo[index].image}",
                  fit: BoxFit.cover,
                  radius: 10,
                  placeHolder: AppImages.galleryPlaceholder,
                ),
              ),
            );
          },
        ),*/
      ),
    );
  }
}
