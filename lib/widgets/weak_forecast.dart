import 'package:flutter/material.dart';

Widget weaklyForecast({
  required String text,
  required String image,
  required String text1,
}) {
  return Column(
    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
         // SizedBox(height: 5),
          Image.asset(image, height: 35, width: 35),
        // SizedBox(height: 10),
          Text(
            text1,
            style: TextStyle(
              fontSize: 18,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ],
  );
}
