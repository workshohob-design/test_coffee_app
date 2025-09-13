import 'package:test_coffee_app/models/my_order_model.dart';

class OrderRepo {
  static final OrderRepo _instance = OrderRepo._interna();
  factory OrderRepo() => _instance;
  OrderRepo._interna();

  List<OrderModel> _items = [];

  List<OrderModel> getLists() {
    return _items;
  }

  void addToItems(OrderModel json) {
    _items.add(json);
  }

  void removeFromList(OrderModel json) {
    int index = 0;
    for (int i = 0; _items.length <= i; i++) {
      if (_items[i].id == json.id) {
        index = i;
      }
    }
    _items.removeAt(index);
  }

  void addCount(OrderModel json) {
    int index = 0;
    index = _items.indexWhere((element) => element.id == json.id);

    _items[index].count = _items[index].count + 1;
  }

  void minusCount(int id) {
    int index = 0;
    for (int i = 0; _items.length <= i; i++) {
      if (_items[i].id == id) {
        index = i;
      }
    }
    if (_items[index].count == 1) {
      _items.removeAt(index);
    } else if (_items[index].count != 1) {
      _items[index].count = _items[index].count - 1;
    }
  }
}
