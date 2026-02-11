part of 'model.dart';

@JsonSerializable()
class AddMoreData {
  String? name;
  List<Items>? items;
  String? id;

  AddMoreData({this.name, this.items, this.id});

  factory AddMoreData.fromJson(Map<String, dynamic> json) => _$AddMoreDataFromJson(json);

  Map<String, dynamic> toJson() => _$AddMoreDataToJson(this);
}

@JsonSerializable()
class Items {
  String? id;
  String? name;
  bool isSelected;

  Items({this.id, this.name, this.isSelected = false});

  factory Items.fromJson(Map<String, dynamic> json) => _$ItemsFromJson(json);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);
}
