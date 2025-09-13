import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InfoDelivery extends StatelessWidget {
  const InfoDelivery({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Delivery Address",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "2nd Door Emi",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
              ),
              Text(
                "Carnation St., Sunflower Village, Brgy. Garden",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                height: 26,
                child: Center(
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: 12),
                      Text("  Edit Address", style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                height: 26,
                child: Center(
                  child: Row(
                    children: [
                      Icon(Icons.note, size: 12),
                      Text("  Edit Address", style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
