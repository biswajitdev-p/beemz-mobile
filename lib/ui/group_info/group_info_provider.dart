part of 'group_info_view.dart';

class GroupInfoProvider extends BaseProvider {
  GroupInfoProvider(BuildContext context) : super(context);

  List<Media> mediaList = [
    Media(
      img: AppImages.mediaImg1,
    ),
    Media(
      img: AppImages.mediaImg2,
    ),
    Media(
      img: AppImages.mediaImg3,
    ),
    Media(
      img: AppImages.mediaImg4,
      playIcon: AppImages.playIcon,
      time: "01:00",
    ),
    Media(
      img: AppImages.mediaImg6,
    ),
    Media(
      img: AppImages.mediaImg1,
    ),
    Media(
      img: AppImages.mediaImg2,
      time: "",
    ),
    Media(
      img: AppImages.mediaImg3,
    ),
    Media(
      img: AppImages.mediaImg4,
    ),
    Media(
      img: AppImages.mediaImg6,
      playIcon: AppImages.playIcon,
      time: "01:00",
    ),
    Media(
      img: AppImages.mediaImg1,
    ),
    Media(
      img: AppImages.mediaImg6,
    ),
    Media(
      img: AppImages.mediaImg2,
    ),
    Media(
      img: AppImages.mediaImg3,
    ),
    Media(
      img: AppImages.mediaImg4,
      playIcon: AppImages.playIcon,
      time: "02:00",
    ),
    Media(
      img: AppImages.mediaImg1,
    ),
    Media(
      img: AppImages.mediaImg4,
    ),
    Media(
      img: AppImages.mediaImg2,
    ),
    Media(
      img: AppImages.mediaImg1,
    ),
    Media(
      img: AppImages.mediaImg3,
    ),
    Media(
      img: AppImages.mediaImg1,
    ),
    Media(
      img: AppImages.mediaImg4,
    ),
    Media(
      img: AppImages.mediaImg3,
      playIcon: AppImages.playIcon,
      time: "02:00",
    ),
    Media(
      img: AppImages.mediaImg2,
    ),
  ];

  List<Links> linksList = [
    Links(
      link: "www.flipkart.com",
      linkDesc: "https://www.flipkart.com/tyy/4io/~cs-raowkdmn1v/pr...",
    ),
    Links(
      link: "www.amazon.com",
      linkDesc:
          "https://www.amazon.com/Apple-AirPods-Charging-Latest-Model/dp/B07PXGQC1Q/ref=lp_16225009011_1_1",
    ),
    Links(
      link: "www.meesho.com",
      linkDesc:
          "https://www.meesho.com/classic-glamorous-women-dresses/p/1z0mwp",
    ),
    Links(
      link: "www.jiomart.com",
      linkDesc:
          "https://www.jiomart.com/p/fashion/fargo-grey-leatherette-handbag-pack-of-5/591812580",
    ),
    Links(
      link: "www.myntra.com",
      linkDesc:
          "https://www.myntra.com/kurta-sets/nayo/nayo-women-red-floral-printed-kurta-with-trouser--dupatta/14709966/buy",
    ),
    Links(
      link: "www.flipkart.com",
      linkDesc: "https://www.flipkart.com/tyy/4io/~cs-raowkdmn1v/pr...",
    ),
    Links(
      link: "www.amazon.com",
      linkDesc:
          "https://www.amazon.com/Apple-AirPods-Charging-Latest-Model/dp/B07PXGQC1Q/ref=lp_16225009011_1_1",
    ),
    Links(
      link: "www.meesho.com",
      linkDesc:
          "https://www.meesho.com/classic-glamorous-women-dresses/p/1z0mwp",
    ),
  ];

  List<Document> documentList = [
    Document(pdfName: "Name.pdf", date: "07/05/2016", mb: "7.1 Mb"),
    Document(pdfName: "Name.pdf", date: "12/06/2020", mb: "2.7 Mb"),
    Document(pdfName: "Name.pdf", date: "07/05/2016", mb: "7.1 Mb"),
    Document(pdfName: "Name.pdf", date: "12/06/2020", mb: "2.7 Mb"),
    Document(pdfName: "Name.pdf", date: "07/05/2016", mb: "7.1 Mb"),
    Document(pdfName: "Name.pdf", date: "12/06/2020", mb: "2.7 Mb"),
    Document(pdfName: "Name.pdf", date: "07/05/2016", mb: "7.1 Mb"),
    Document(pdfName: "Name.pdf", date: "12/06/2020", mb: "2.7 Mb"),
  ];

  TabController? tabController;

  void initTabController(TickerProvider tickerProvider) {
    tabController = TabController(length: 3, vsync: tickerProvider);
  }

  Future<void> launchUrlBrowser(int index) async {
    final url = "https://${linksList[index].link}";
    if (!url.toString().isNullOrEmpty) {
      await launchUrl(url);
    }
  }

  void onNext(BuildContext context) {
    Navigator.of(context).pushNamed(GroupDetailsView.routeName,
    );
  }
}

class Media {
  String? img;
  String? playIcon;
  String? time;

  Media({
    this.img,
    this.playIcon,
    this.time,
  });
}

class Links {
  String? link;
  String? linkDesc;

  Links({
    this.link,
    this.linkDesc,
  });
}

class Document {
  String? pdfName;
  String? date;
  String? mb;

  Document({
    this.pdfName,
    this.date,
    this.mb,
  });
}
