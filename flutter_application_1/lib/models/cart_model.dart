import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void addItem() {
    _count++;
    notifyListeners();
  }

  void removeItem() {
    if (_count > 0) {
      _count--;
      notifyListeners();
    }
  }

  void clear() {
    _count = 0;
    notifyListeners();
  }
}
