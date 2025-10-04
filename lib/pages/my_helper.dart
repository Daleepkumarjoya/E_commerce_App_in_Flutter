import 'dart:ui';

import 'package:flutter/material.dart';

class MyHelper {
  static CustomMaterial({required String img, required String text, required}) {
    return Padding(
      padding: EdgeInsets.only(left: 8, right: 8, top: 5, bottom: 5),
      child: Material(
        shadowColor: Colors.blueGrey,
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        elevation: 3.0,
        child: Container(
          margin: EdgeInsets.all(10),
          child: Row(
            children: [
              Image.asset(
                img.toString(),
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 5),
              Text(
                text.toString(),
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static CustomCard({
    required String img,
    required String text,
    required int price,
    required String MobileColors,
  }) {
    return Material(
      shadowColor: Colors.blueGrey,
      color: Colors.white,
      elevation: 3,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 200,
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Center(
              child: ClipRRect(
                child: Image.asset(
                  img,
                  height: 130,
                  width: 130,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              text,
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              MobileColors,
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$$price",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.blue),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
