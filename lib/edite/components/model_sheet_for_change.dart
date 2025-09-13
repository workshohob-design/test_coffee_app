
import 'package:flutter/material.dart';
import 'package:test_coffee_app/app_widget/my_bottom_nav_bar.dart';
import 'package:test_coffee_app/models/my_coffee_model.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/repo/coffee_repo.dart';

class ModelSheetForChange extends StatefulWidget {
  const ModelSheetForChange({super.key, required this.item});
  final CoffeeModel item;
  @override
  State<ModelSheetForChange> createState() => _ModelSheetForChangeState();
}

class _ModelSheetForChangeState extends State<ModelSheetForChange> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _img = TextEditingController();
  final TextEditingController _dicrabe = TextEditingController();
  final TextEditingController _ingridients = TextEditingController();


  final _key = GlobalKey<FormState>();
  final RegExp coffeeNameRegex = RegExp(r"^[A-Za-z\s'\-]+$");
  final urlRegex = RegExp(
    r'^(https?:\/\/)?' // optional http or https
    r'(www\.)?' // optional www
    r'[a-zA-Z0-9\-]+\.' // domain name
    r'[a-zA-Z]{2,}' // top-level domain
    r'(\/[^\s]*)?$', // optional path
  );
  final ingredientsRegex = RegExp(
    r"^[A-Za-z0-9\s'\-]+(,\s*[A-Za-z0-9\s'\-]+)+$",
  );


void enterText(){

  _name.text=widget.item.title;
  _img.text=widget.item.image;
  _dicrabe.text=widget.item.description;

}

  @override
  Widget build(BuildContext context) {
    enterText();
    return Form(
      key: _key,
      child: Container(
        height: MediaQuery.of(context).size.height - 150,
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,

            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "change Coffee",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                ],
              ),

              SizedBox(height: 35),
              Row(
                children: [
                  Text(
                    "  Name",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _name,
                cursorColor: Colors.black87,
                decoration: InputDecoration(
                  hintText: "Name",
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter a coffee name";
                  }
                  if (!coffeeNameRegex.hasMatch(value.trim())) {
                    return "Only letters, spaces, apostrophes, and hyphens allowed";
                  }
                  return null;
                },
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Text(
                    "  Image",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _img,
                cursorColor: Colors.black87,
                decoration: InputDecoration(
                  hintText: "Image",
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a URL";
                  }
                  if (!urlRegex.hasMatch(value)) {
                    return "Enter a valid URL";
                  }
                  return null;
                },
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Text(
                    "  Description",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _dicrabe,
                cursorColor: Colors.black87,
                decoration: InputDecoration(
                  hintText: "Description",
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter a description";
                  }
                  return null;
                },
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Text(
                    "  Ingridients",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              SizedBox(height: 10),
              TextFormField(
                cursorColor: Colors.black87,
                decoration: InputDecoration(
                  hintText: "Ingridents",
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter ingredients";
                  }
                  if (!ingredientsRegex.hasMatch(value.trim())) {
                    return "Enter at least 2 ingredients separated by commas";
                  }
                  return null;
                },
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 60,
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainColor,
                        ),
                        onPressed: () {
                          // if (_key.currentState!.validate()) {
                          CoffeeRepo().updateProduct(
                            CoffeeModel(
                              price: 100,
                              ingredients: _ingridients.text
                                  .split(',')
                                  .map((e) => e.toString())
                                  .toList(),
                              image: _img.text,
                              description: _dicrabe.text,
                              title: _name.text,
                              id: 0,
                            ),
                            widget.item.id.toString(),
                            IsHot().type(),
                          );
                         Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BottomNavBar(index: 3),
                        ),
                        (route) => false, 
                      );
                          // }
                        },
                        child: Text(
                          "Change Coffee",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
