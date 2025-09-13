import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_coffee_app/app_models/my_app_bar.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/order/components/info_delivery.dart';
import 'package:test_coffee_app/order/components/order_list.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
          Container(height: 300, color: AppColors.mainColor),
          ListView(
            children: [
              MyAppBar(),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                padding: EdgeInsets.all(5),
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.white,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          index = 0;
                          setState(() {});
                        },
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: index == 0
                                ? AppColors.mainColor
                                : Colors.white,
                          ),
                          child: Center(
                            child: Text(
                              "Deliver",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: index != 0? Colors.black : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          index = 1;
                          setState(() {});
                        },
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: index == 1
                                ? AppColors.mainColor
                                : Colors.white,
                          ),
                          child: Center(
                            child: Text(
                              "Pick Up",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: index != 1 ? Colors.black : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              InfoDelivery(),
              OrderList(),
              SizedBox(height: 100),
            ],
          ),
        ],
      ),
    );
  }
}
