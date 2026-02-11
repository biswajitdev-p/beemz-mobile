part of 'group_members_view.dart';

class GroupMembersProvider extends BaseProvider {
  GroupMembersProvider(BuildContext context
      ):super(context);



  List<Map<String, dynamic>> popIpMenu =[
    {
      "name": "Remove Admin",
      "id": 1
    },
    {
      "name": "Make Admin",
      "id": 2
    }
  ];

  List<GroupMembersModel> groupmembers = [
    GroupMembersModel(
      profileImage: AppImages.girlImage,
      userName: "Guy Hawkins (Admin)",
      subtitle: "Designation",
    ),
    GroupMembersModel(
      profileImage: AppImages.girlImage,
      userName: "Annette Black",
      subtitle: "Designation",

    ),
    GroupMembersModel(
      profileImage: AppImages.girlImage,
      userName: "Ralph Edwards",
      subtitle: "Designation",

    ),
    GroupMembersModel(
      profileImage: AppImages.girlImage,
      userName: "Eleanor Pena",
      subtitle: "Designation",

    ),
    GroupMembersModel(
      profileImage: AppImages.girlImage,
      userName: "Bessie Cooper",
      subtitle: "Designation",

    ),
    GroupMembersModel(
      profileImage: AppImages.girlImage,
      userName: "Esther Howard",
      subtitle: "Designation",

    ),
    GroupMembersModel(
      profileImage: AppImages.girlImage,
      userName: "Cameron Williamson",
      subtitle: "Designation",

    ),
  ];

  void onNext(BuildContext context) {}

}
class GroupMembersModel {
  String? profileImage;
  String userName;
  String subtitle;

  GroupMembersModel({
    this.profileImage,
    required this.userName,
    required this.subtitle,
  });
}