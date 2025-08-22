import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  var text, onTap, controller;

  CustomTextfield({this.text, this.onTap, this.controller});
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyle(color: Colors.white),
      cursorColor: Colors.white,

      decoration: InputDecoration(
        suffixIcon: InkWell(
          onTap: () {},
          child: Icon(Icons.search, color: Colors.white),
        ),
        hintText: "Search city",
        hintStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
      ),
    );
  }
}
