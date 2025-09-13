import "dart:convert";

import "package:http/http.dart" as http;
import "package:test_coffee_app/models/my_coffee_model.dart";

class CoffeeRepo {
  Future<List<CoffeeModel>> getCoffees(String isHot) async {
    try {
      final response = await http.get(
        Uri.parse("https://api.sampleapis.com/coffee/$isHot"),
        headers: {"Accept": "application/json"},
      );
      final List data = jsonDecode(response.body);

      List<CoffeeModel> coffee = data.map((json) {
        return CoffeeModel.fromJson(json);
      }).toList();

      if (response.statusCode == 200 || response.statusCode == 201) {
        return coffee;
      }
      throw response.statusCode.toString();
    } catch (a, s) {
      print(a);
      print(s);
      rethrow;
    }
  }

  Future<void> deleteProduct(String userId, String isHot) async {
    try {
      final response = await http.delete(
        Uri.parse("https://api.sampleapis.com/coffee/$isHot/$userId"),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      );
    } catch (a, s) {
      print(s);
      print(a);
      rethrow;
    }
  }

  Future<CoffeeModel> updateProduct(
    CoffeeModel product,
    String id,
    String isHot,
  ) async {
    try {
      final response = await http.put(
        Uri.parse("https://api.sampleapis.com/coffee/$isHot/$id"),
        body: jsonEncode({
          "description": product.description,
          "id": product.id,
          "image": product.image,
          "ingredients": product.ingredients,
          "title": product.title,
        }),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      );
      print(response.statusCode);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CoffeeModel pro = CoffeeModel.fromJson(data);
        // print(response.statusCode);
        // print(user);

        return pro;
      }

      throw "erorr";
    } catch (a, s) {
      print(s);
      print(a);

      rethrow;
    }
  }

  Future<CoffeeModel> cruateProduct(CoffeeModel product, String isHot) async {
    try {
      final response = await http.post(
        Uri.parse("https://api.sampleapis.com/coffee/$isHot"),
        body: jsonEncode({
          "description": product.description,
          "id": product.id,
          "image": product.image,
          "ingredients": [...product.ingredients],
          "title": product.title,
        }),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      );
      print(response.statusCode);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CoffeeModel pro = CoffeeModel.fromJson(data);
        print(pro);

        return pro;
      }

      throw "erorr";
    } catch (a, s) {
      print(s);
      print(a);

      rethrow;
    }
  }
}

class IsHot {
  static final IsHot _instance = IsHot._interna();
  factory IsHot() => _instance;
  IsHot._interna();

  bool isHott = true;
  String type() {
    return isHott ? "hot" : "iced";
  }

  void isCold(String ishot) {
    isHott = ishot == "hot" ? true : false;
  }
}


  // Future<List<UserModel>> getUsers() async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse("https://6893528fc49d24bce86a553f.mockapi.io/users"),
  //       headers: {"Accept": "application/json"},
  //     );
  //     final List data = jsonDecode(response.body);
  //     final List<UserModel> users = data
  //         .map((json) => UserModel.fromJson(json))
  //         .toList();
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       return users;
  //     }

  //     throw "erorr";
  //   } catch (a, s) {
  //     print(s);
  //     print(a);

  //     rethrow;
  //   }
  // }

  // Future<UserModel> cruateUser(UserModel user) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse("https://6893528fc49d24bce86a553f.mockapi.io/users"),
  //       body: jsonEncode({
  //         "name": user.name,
  //         "avatar": user.avatar,
  //         "dataOfBirthd": user.dataOfBirthd,
  //         "carts": user.carts,
  //         "surname": user.surname,
  //         "lastname": user.lastname,
  //         "email": user.email,
  //         "pw": user.pw,
  //         "phoneNumber": user.phoneNumber,
  //       }),
  //       headers: {
  //         "Accept": "application/json",
  //         "Content-Type": "application/json",
  //       },
  //     );

  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       final Map<String, dynamic> data = jsonDecode(response.body);
  //       final UserModel user = UserModel.fromJson(data);

  //       return user;
  //     }

  //     throw "erorr";
  //   } catch (a, s) {
  //     print(s);
  //     print(a);

  //     rethrow;
  //   }
  // }

  // Future<UserModel> getUser(String userId) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse("https://6893528fc49d24bce86a553f.mockapi.io/users/$userId"),
  //       headers: {
  //         "Accept": "application/json",
  //         "Content-Type": "application/json",
  //       },
  //     );

  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       final Map<String, dynamic> data = jsonDecode(response.body);
  //       final UserModel user = UserModel.fromJson(data);

  //       return user;
  //     }

  //     throw "erorr";
  //   } catch (a, s) {
  //     print(s);
  //     print(a);

  //     rethrow;
  //   }
  // }

  // Future<UserModel> updateUser(UserModel user, String id) async {
  //   try {
  //     final response = await http.put(
  //       Uri.parse("https://6893528fc49d24bce86a553f.mockapi.io/users/$id"),
  //       body: jsonEncode({
  //         "name": user.name,
  //         "avatar": user.avatar,
  //         "dataOfBirthd": user.dataOfBirthd,
  //         "carts": user.carts.map((e) {
  //           return {
  //             "type": e.type,
  //             "number": e.number,
  //             "endDate": e.endDate,
  //             "balance": e.balance,
  //           };
  //         }).toList(),
  //         "surname": user.surname,
  //         "lastname": user.lastname,
  //         "email": user.email,
  //         "pw": user.pw,
  //         "phoneNumber": user.phoneNumber,
  //         // "translates": user.translates.map((e) {
  //         //   return {"type": e.type, "price": e.price, "date": e.date,"id":"20392"};
  //         // }).toList(),
  //       }),
  //       headers: {
  //         "Accept": "application/json",
  //         "Content-Type": "application/json",
  //       },
  //     );
  //     print(response.statusCode);

  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       final Map<String, dynamic> data = jsonDecode(response.body);
  //       final UserModel user = UserModel.fromJson(data);
  //       print(response.statusCode);
  //       print(user);

  //       return user;
  //     }

  //     throw "erorr";
  //   } catch (a, s) {
  //     print(s);
  //     print(a);

  //     rethrow;
  //   }
  // }

  // Future<UserModel> deleteUser(String userId) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse("https://6893528fc49d24bce86a553f.mockapi.io/users/$userId"),
  //       headers: {
  //         "Accept": "application/json",
  //         "Content-Type": "application/json",
  //       },
  //     );

  //     if (response.statusCode < 200 || response.statusCode > 201) {
  //       throw "erorr";
  //     }

  //     throw "erorr";
  //   } catch (a, s) {
  //     print(s);
  //     print(a);

  //     rethrow;
  //   }
  // }
