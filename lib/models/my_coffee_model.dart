// class CoffeeModel {
//   final String title;
//   final String description;
//   // final List ingredients;
//   final String image;
//   final int id;
//   // final bool isFavorite;

//   CoffeeModel({
//     required this.title,
//     required this.description,
//     // required this.ingredients,
//     required this.image,
//     required this.id,
//     // required this.isFavorite,
//   });

//   factory CoffeeModel.fromJson(Map<String, dynamic> json) {
//     return CoffeeModel(
//       title: json["title"].toString() ?? "",
//       description: json["description"].toString() ?? "",
//       // ingredients: json['ingredients'] is List
//       //     ? List.from(
//       //         json["ingredients"].map((e) {
//       //           return "e.toString()";
//       //         }).toList(),
//       //       )
//       //     : [],
//       image: json["image"].toString() ?? "",
//       id: int.tryParse(json["id"]) ?? 0,
//       // isFavorite: json['isFavorite'] is bool ? json['isFavorite'] : false,
//     );
//   }
// }

class CoffeeModel {
  final int id;
  final String title;
  final String description;
  final String image;
  final List<String> ingredients;
  final double price;

  CoffeeModel({
    required this.price,
    required this.ingredients,
    required this.image,
    required this.description,
    required this.title,
    required this.id,
  });

  factory CoffeeModel.fromJson(Map<String, dynamic> json) {
    return CoffeeModel(
      id: json["id"],
      title: json["title"],
      description: json["description"],
      image: json["image"],
      ingredients: parseIngredients(json['ingredients']),
      price: 100.0,
    );
  }
}

List<String> parseIngredients(data) {
  if (data == null) return ['Coffee'];
  if (data is String) {
    return data.split(',').map((e) => e.toString()).toList();
  }
  return List.from((data as List).map((e) => e.toString()).toList());
}
