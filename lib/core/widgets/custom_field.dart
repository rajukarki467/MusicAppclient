import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool isObscureText;
  final bool readOnly;
  final VoidCallback? onTap;
  const CustomField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isObscureText = false,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.trim().isEmpty) {
          return "$hintText is missing ";
        }
        return null;
      },
      onTap: onTap,
      readOnly: readOnly,
      controller: controller,
      obscureText: isObscureText,
      decoration: InputDecoration(hintText: hintText),
      obscuringCharacter: '*',
    );
  }
}
