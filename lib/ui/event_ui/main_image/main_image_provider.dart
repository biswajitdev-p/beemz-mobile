part of 'main_image_view.dart';

class MainImageProvider extends BaseProvider {
  MainImageProvider(super.context);

  List<MainImages> mainImagesList = [
    MainImages(image: AppImages.mediaImg1),
    MainImages(image: AppImages.mediaImg2),
    MainImages(image: AppImages.mediaImg3, radioImage: AppImages.radio),
    MainImages(image: AppImages.mediaImg4),
    MainImages(image: AppImages.mediaImg6),
    MainImages(image: AppImages.mediaImg1),
    MainImages(image: AppImages.mediaImg2),
    MainImages(image: AppImages.mediaImg3),
  ];
}

class MainImages {
  String image;
  String? radioImage;

  MainImages({
    required this.image,
    this.radioImage,
  });
}
