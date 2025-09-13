// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:test_coffee_app/my_colors.dart';
// import 'package:test_coffee_app/repo/coffee_repo.dart';

// class MyDrawer extends StatelessWidget {
//   const MyDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       width: 300,
//       backgroundColor: Colors.grey.shade200,

//       child: Stack(
//         children: [
//           Container(height: 250, color: AppColors.mainColor),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               SizedBox(
//                 width: 300,
//                 height: 200,
//                 child: Image.asset("lib/assets/GIF.png"),
//               ),
//               SizedBox(height: 80),
//               Padding(
//                 padding: EdgeInsets.all(15),
//                 child: Column(
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         IsHot().isCold("iced");
//                         // setState(() {});
//                         Navigator.pop(context);
//                       },
//                       child: Container(
//                         height: 50,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(10),
//                           color: Colors.white,
//                         ),
//                         child: Center(
//                           child: Row(
//                             children: [
//                               SizedBox(width: 20),
//                               Icon(Icons.ac_unit, color: Colors.blueAccent),
//                               Text(
//                                 "   Iced Coffee",
//                                 style: TextStyle(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                     InkWell(
//                       onTap: () {
//                         IsHot().isCold("hot");
//                         // setState(() {});
//                         Navigator.pop(context);
//                       },
//                       child: Container(
//                         height: 50,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(10),
//                           color: Colors.white,
//                         ),
//                         child: Center(
//                           child: Row(
//                             children: [
//                               SizedBox(width: 20),
//                               Icon(
//                                 Icons.local_fire_department,
//                                 color: const Color.fromARGB(255, 237, 42, 28),
//                               ),
//                               Text(
//                                 "   Hot Coffee",
//                                 style: TextStyle(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
