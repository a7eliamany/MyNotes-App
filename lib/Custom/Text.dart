import 'package:flutter/material.dart';

Widget MyText(
  String data,
  double fontsize,
  Color color,
  TextStyle textstyle,
  bool custom,
) {
  return Text(
    data,
    style: (custom == false)
        ? TextStyle(fontSize: fontsize, color: color, fontFamily: "Bungee")
        : textstyle,
  );
}
