import 'package:flutter/material.dart';

class CustomTextForm extends StatelessWidget {
  final String label;
  final TextEditingController? controller;

  const CustomTextForm({Key? key, required this.label, this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
    );
  }
}
