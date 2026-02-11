import 'package:core/core.dart';
import 'package:data/data.dart';

class AddMoreProvider extends BaseProvider {
  List<MainCategory> addMoreList = [];

  CategoryName? name;

  int selectedCategories = 0;


  AddMoreProvider(super.context, this.addMoreList, this.name) {
    if (name != null) {
      for (var element in addMoreList) {
        element.child?.forEach((element) {
          if (element.id == name?.id) {
            element.isSelected = true;
            notifyListeners();
          }
        });
      }
    }
  }
}
