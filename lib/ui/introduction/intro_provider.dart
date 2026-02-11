part of 'intro_screen.dart';

class IntroProvider extends BaseProvider {
  PageController pageController = PageController(initialPage: 0, viewportFraction: 1);
  carousel_slider.CarouselSliderController buttonCarouselController = carousel_slider.CarouselSliderController();
  List<IntroItemModel> introList = [
    IntroItemModel(
        title: S.current.firstIntroTitle,
        des: S.current.firstIntroDescription,
        image: AppImages.firstIntroImage,
        btnTitle: S.current.next),
    IntroItemModel(
        title: S.current.secondIntroTitle,
        des: S.current.secondIntroDescription,
        image: AppImages.secondIntroImage,
        btnTitle: S.current.next),
    IntroItemModel(
        title: S.current.thirdIntroTitle,
        des: S.current.thirdIntroDescription,
        image: AppImages.thirdIntroImage,
        btnTitle: S.current.btnGetStarted)
  ];

  int index = 0;

  IntroProvider(BuildContext context) : super(context);

  onSkip() {
    pref.isFirstTime = false;
    Navigator.of(context).pushReplacementNamed(LoginView.routeName);
  }

  onNextPage() {
    pref.isFirstTime = false;
    // Navigator.of(context).pushReplacementNamed(LoginView.routeName);
    if (index != introList.length - 1) {
      pageController.jumpToPage(index + 1);
      notifyListeners();
    } else {
    //  print("next page");
      Navigator.of(context).pushReplacementNamed(LoginView.routeName);
      pref.isFirstTime = false;
    }
  }

  onPreviousPage() {
    if (index == 0) {
     // print("back pressed");
      Navigator.of(context).pop();
    } else {
      buttonCarouselController.previousPage();
      notifyListeners();
    }
  }

  onPageChange(int index) {
    this.index = index;
    notifyListeners();
  }
}

class IntroItemModel {
  final String title;
  final String des;
  final String image;
  final String btnTitle;

  const IntroItemModel({
    required this.title,
    required this.des,
    required this.image,
    required this.btnTitle,
  });
}
