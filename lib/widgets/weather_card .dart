import 'package:flutter/material.dart';

Widget detailcard({
  required IconData icon,
  Color? iconColor,
  required String text,
  required String text1,
}) {
  return Row(
    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        children: [
          Icon(icon, size: 28, color: iconColor),
          SizedBox(height: 10),
          Text(text, style: TextStyle(fontSize: 18, color: Colors.black)),
          Text(text1, style: TextStyle(fontSize: 14, color: Colors.black)),
        ],
      ),
    ],
  );
}
