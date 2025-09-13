import 'package:test_coffee_app/models/my_coffee_model.dart';

class FavoriteRepo {
  static final FavoriteRepo _instance = FavoriteRepo._interna();
  factory FavoriteRepo() => _instance;
  FavoriteRepo._interna();

  List<CoffeeModel> _items = [];

  List<CoffeeModel> getLists() {
    return _items;
  }

  void addToItems(CoffeeModel json) {
    _items.add(json);
  }

  void removeFromList(CoffeeModel json) {
    int index = 0;
    for (int i = 0; _items.length <= i; i++) {
      if (_items[i].id == json.id) {
        index = i;
      }
    }
    _items.removeAt(index);
  }
}
