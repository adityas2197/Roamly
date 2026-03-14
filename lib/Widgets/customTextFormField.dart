import 'package:flutter/material.dart';
import 'package:roamly/constants.dart';


class CustomTextFormField extends StatefulWidget {
  TextEditingController controller;
  String hintText;
  TextInputType inputType;
  bool isEnabled;
  CustomTextFormField({super.key,required this.controller,required this.hintText,required this.inputType,required this.isEnabled});

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.inputType,
      enabled: widget.isEnabled,
      decoration: InputDecoration(
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(cardBorderRadius)
        ),
        hintText: widget.hintText,

      ),
    );
  }
}
