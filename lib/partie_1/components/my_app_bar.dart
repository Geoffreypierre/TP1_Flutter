import 'package:flutter/material.dart';

class MyAppBar extends AppBar {
  MyAppBar({super.key})
    : super(
        title: Text("Profile Home Page", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      );
}
