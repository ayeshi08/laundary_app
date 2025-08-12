import 'package:flutter/foundation.dart';

class DropdownProvider extends ChangeNotifier {
  String? selectedItem1;
  String? selectedItem2;

  void setSelectedItem1(String? newItem) {
    selectedItem1 = newItem;
    notifyListeners();
  }

  void setSelectedItem2(String? newItem) {
    selectedItem2 = newItem;
    notifyListeners();
  }
  void setSelectedItem3(String? newItem) {
    selectedItem2 = newItem;
    notifyListeners();
  }
}
