import 'package:flutter/material.dart';
import 'package:practical_5_state_mangement/item.dart';

class CartProvider extends ChangeNotifier { //notify changes on data
  final List<Item> itemList = [];

  void add(Item item){
    itemList.add(item);
    notifyListeners();

  }

  void remove(Item item){
    itemList.remove(item);
    notifyListeners();
  }
}
