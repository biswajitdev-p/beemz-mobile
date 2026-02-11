import 'dart:io';

import 'package:flutter/material.dart';
import 'package:layout/layout.dart';
import 'package:resources/resources.dart';

class ImageDialog extends StatelessWidget {
  final String? imagePath;
  final String? imageUrl;

  const ImageDialog({this.imageUrl, this.imagePath, Key? key})
      : assert(imageUrl != null || imagePath != null),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppColor.white.withAlpha(200),
        shadowColor: AppColor.primary.withOpacity(0.2),
      ),
      backgroundColor: Colors.transparent,
      body: Builder(builder: (context) {
        return SizedBox.expand(
          child: InteractiveViewer(
            minScale: 0.5,
            maxScale: 4.0,
            // boundaryMargin: PaddingValue.normal,
            child: Padding(
              padding: MediaQuery.of(context).padding,
              child: Builder(builder: (context) {
                if (imagePath != null) {
                  return Hero(
                    tag: "image_$imagePath",
                    child: Image.file(File(imagePath!), fit: BoxFit.contain),
                  );
                } else if (imageUrl != null) {
                  return Hero(
                    tag: "image_$imageUrl",
                    child: CachedImage(imageUrl: imageUrl!, fit: BoxFit.contain),
                  );
                }
                return const SizedBox.shrink();
              }),
            ),
          ),
        );
      }),
    );
  }
}


