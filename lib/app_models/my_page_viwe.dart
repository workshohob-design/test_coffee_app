import 'package:flutter/material.dart';

class MyPageViwe extends StatelessWidget {
  const MyPageViwe({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            color: Colors.transparent,
            margin: EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset("lib/assets/Banner.png", fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}
