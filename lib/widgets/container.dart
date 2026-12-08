import 'package:flutter/material.dart';

Widget ContainerSize({
  required IconData icon,
  required String txt1,
  required String txt2,
}) {
  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.55),
      borderRadius: BorderRadius.circular(20),
    ),

    child: Column(
      children: [
        Icon(icon, color: Colors.black),
        Text(txt1, style: TextStyle(color: Colors.black)),
        Text(txt2, style: TextStyle(color: Colors.black)),
      ],
    ),
  );
}
