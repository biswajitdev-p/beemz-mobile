part of 'select_contact_view.dart';

class SelectContactProvider extends BaseProvider {
  SelectContactProvider(super.context);

  List<ContactModel> contactList = [
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Jacob Jones",
        statusLine: "Status line here"),
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Courtney Henry",
        statusLine: "Status line here"),
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Bessie Cooper",
        statusLine: "Status line here"),
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Ronald Richard",
        statusLine: "Status line here"),
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Cody Fisher",
        statusLine: "Status line here"),
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Theresa Webb",
        statusLine: "Status line here"),
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Kathryn Murphy",
        statusLine: "Status line here"),
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Savannah Nguyen",
        statusLine: "Status line here"),
    ContactModel(
        profileImage: AppImages.girlImage,
        userName: "Dianne Russell",
        statusLine: "Status line here"),
  ];

  void selectContact(int index) {
    contactList[index].isSelected = !contactList[index].isSelected;
    notifyListeners();
  }

  void onCompleteProfile() {
    Navigator.of(context).pushNamed(ProfileSuccessView.routeName);
  }
}

class ContactModel {
  String profileImage;
  String userName;
  String statusLine;
  bool isSelected;

  ContactModel({
    required this.profileImage,
    required this.userName,
    required this.statusLine,
    this.isSelected = false,
  });
}
