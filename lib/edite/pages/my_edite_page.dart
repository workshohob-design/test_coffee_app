import 'package:flutter/material.dart';
import 'package:test_coffee_app/app_models/my_app_bar.dart';
import 'package:test_coffee_app/edite/components/item_model.dart';
import 'package:test_coffee_app/edite/components/model_sheet.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/repo/coffee_repo.dart';

class MyEditePage extends StatefulWidget {
  const MyEditePage({super.key});

  @override
  State<MyEditePage> createState() => _MyEditePageState();
}

class _MyEditePageState extends State<MyEditePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 100, right: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: () {
                showModalBottomSheet(
                  scrollControlDisabledMaxHeightRatio:
                      MediaQuery.of(context).size.height - 150,
                  backgroundColor: Colors.white,
                  showDragHandle: true,
                  context: context,
                  builder: (context) {
                    return ModelSheet();
                  },
                );
              },
              child: Icon(Icons.add, weight: 10),
              backgroundColor: Colors.white,
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          FutureBuilder(
            future: CoffeeRepo().getCoffees(IsHot().type()),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Stack(
                  children: [
                    Container(height: 200, color: AppColors.mainColor),
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        MyAppBar(),
                        SizedBox(height: 30),
                        ListView.builder(
                          itemCount: snapshot.data!.length,
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final item = snapshot.data![index];
                            return ItemModelOfEdite(item: item);
                           },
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
