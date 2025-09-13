import 'package:test_coffee_app/models/my_coffee_model.dart';

class OrderModel {
  final int id;
  final String title;
  final String description;
  final String image;
  final List<String> ingredients;
  final double price;
   bool isLike;
   int count;

  OrderModel({
    required this.count,
    required this.isLike,
    required this.price,
    required this.ingredients,
    required this.image,
    required this.description,
    required this.title,
    required this.id,
  });

  factory OrderModel.fromJson(CoffeeModel json) {
    return OrderModel(
      id: json.id,
      title: json.title,
      description: json.description,
      image: json.image,
      // ignore: unnecessary_null_comparison
      ingredients: json.ingredients != null
          ? List.from(json.ingredients.map((e) => e.toString()).toList())
          : [],
      price: 100.0,
      isLike: false,
      count: 1,
    );
  }
}
