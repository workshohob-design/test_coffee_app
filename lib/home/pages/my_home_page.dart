import 'package:flutter/material.dart';
// import 'package:test_coffee_app/app_widget/my_drawer.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/app_models/my_app_bar.dart';
import 'package:test_coffee_app/home/components/my_normal_page.dart';
import 'package:test_coffee_app/home/components/my_search_page.dart';
import 'package:test_coffee_app/models/my_coffee_model.dart';
import 'package:test_coffee_app/repo/coffee_repo.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _search = TextEditingController();
  bool isSearched = false;
  // bool isHott = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        width: 300,
        backgroundColor: Colors.grey.shade200,

        child: Stack(
          children: [
            Container(height: 250, color: AppColors.mainColor),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  height: 200,
                  child: Image.asset("lib/assets/GIF.png"),
                ),
                SizedBox(height: 80),
                Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          IsHot().isCold("iced");
                          setState(() {});
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Center(
                            child: Row(
                              children: [
                                SizedBox(width: 20),
                                Icon(Icons.ac_unit, color: Colors.blueAccent),
                                Text(
                                  "   Iced Coffee",
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      InkWell(
                        onTap: () {
                          IsHot().isCold("hot");
                          setState(() {});
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Center(
                            child: Row(
                              children: [
                                SizedBox(width: 20),
                                Icon(
                                  Icons.local_fire_department,
                                  color: const Color.fromARGB(255, 237, 42, 28),
                                ),
                                Text(
                                  "   Hot Coffee",
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey.shade100,
      body: ListView(
        children: [
          FutureBuilder(
            future: CoffeeRepo().getCoffees(IsHot().type()),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Stack(
                  children: [
                    Container(height: 300, color: AppColors.mainColor),
                    Column(
                      children: [
                        MyAppBar(),
                        SizedBox(
                          height: 70,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 10,
                            ),
                            child: TextField(
                              cursorColor: AppColors.mainColor,
                              cursorOpacityAnimates: false,
                              onChanged: (value) {
                                isSearched = true;
                                setState(() {});
                              },

                              onEditingComplete: () {
                                isSearched = !isSearched;
                                setState(() {});
                              },
                              onTapOutside: (value) {
                                isSearched = !isSearched;
                                setState(() {});
                              },

                              controller: _search,
                              decoration: InputDecoration(
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: AppColors.mainColor,
                                ),
                                hint: Text(
                                  "Search",
                                  style: TextStyle(color: Colors.grey),
                                ),
                                fillColor: Colors.grey.shade100,
                                filled: true,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Colors.white),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Colors.white),
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          child: isSearched == false
                              ? NormalPage(
                                  coffees: snapshot.data as List<CoffeeModel>,
                                  isHot: IsHot().isHott,
                                )
                              : SearchPage(
                                  title: _search.text.toString(),
                                  coffees: snapshot.data as List<CoffeeModel>,
                                ),
                        ),
                        SizedBox(height: 100),
                      ],
                    ),
                  ],
                );
              } else if (snapshot.hasError) {
                return Text(snapshot.error.toString());
              } else {
                return SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.mainColor,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
