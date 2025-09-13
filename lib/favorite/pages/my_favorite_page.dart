import 'package:flutter/material.dart';
import 'package:test_coffee_app/app_models/my_app_bar.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/repo/favorite_repo.dart';

class MyFavoritePage extends StatefulWidget {
  const MyFavoritePage({super.key});

  @override
  State<MyFavoritePage> createState() => _MyFavoritePageState();
}

class _MyFavoritePageState extends State<MyFavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: ListView(
        children: [
          Stack(
            children: [
              Container(height: 300, color: AppColors.mainColor),
              Column(
                children: [
                  MyAppBar(),
                  (FavoriteRepo().getLists().isNotEmpty
                      ? ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: FavoriteRepo().getLists().length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final item = FavoriteRepo().getLists()[index];
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.white,
                              ),
                              margin: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 5,
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),

                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 80,
                                        height: 80,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          child: Image.network(
                                            item.image,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            item.title,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            item.ingredients[0],
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      FavoriteRepo().removeFromList(item);
                                      setState(() {});
                                    },
                                    icon: Icon(
                                      Icons.favorite,
                                      color: Colors.redAccent,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        )
                      : SizedBox(
                          height: MediaQuery.of(context).size.height - 200,
                          child: Center(child: Text("Empty")),
                        )),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}


// Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 children: [
//                                   SizedBox(
//                                     height: 52,
//                                     width: 52,
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(12),
//                                       child: Image.network(
//                                         item.image,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(width: 15),
                                  // Column(
                                  //   crossAxisAlignment:
                                  //       CrossAxisAlignment.start,
                                  //   mainAxisAlignment:
                                  //       MainAxisAlignment.spaceAround,
                                  //   children: [
                                  //     Text(
                                  //       item.title,
                                  //       style: TextStyle(
                                  //         fontSize: 16,
                                  //         fontWeight: FontWeight.w800,
                                  //       ),
                                  //     ),
                                  //     Text(
                                  //       item.ingredients[0],
                                  //       style: TextStyle(
                                  //         fontSize: 12,
                                  //         color: Colors.grey,
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   InkWell(
//                                     borderRadius: BorderRadius.circular(20),
//                                     onTap: () {
//                                       if (item.count != 1) {
//                                         OrderRepo().minusCount(item.id);
//                                       } else {
//                                         OrderRepo().removeFromList(item);
//                                       }
//                                       setState(() {});
//                                     },
//                                     child: Container(
//                                       height: 28,
//                                       width: 28,
//                                       decoration: BoxDecoration(
//                                         border: Border.all(
//                                           color: Colors.grey.shade200,
//                                         ),
//                                         color: Colors.white,
//                                         borderRadius: BorderRadius.circular(20),
//                                       ),
//                                       child: Icon(Icons.remove, size: 14),
//                                     ),
//                                   ),
//                                   SizedBox(width: 15),
//                                   Text(
//                                     item.count.toString(),
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w800,
//                                     ),
//                                   ),
//                                   SizedBox(width: 15),
//                                   InkWell(
//                                     borderRadius: BorderRadius.circular(20),
//                                     onTap: () {
//                                       OrderRepo().addCount(item);
//                                       setState(() {});
//                                     },
//                                     child: Container(
//                                       height: 28,
//                                       width: 28,
//                                       decoration: BoxDecoration(
//                                         border: Border.all(
//                                           color: Colors.grey.shade200,
//                                         ),
//                                         color: Colors.white,
//                                         borderRadius: BorderRadius.circular(20),
//                                       ),
//                                       child: Icon(Icons.add, size: 14),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
                          