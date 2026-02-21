import 'package:flutter/material.dart';

typedef OnChanged = void Function(String);
typedef OnValidator = String? Function(String?)?;
class CustomTextfield extends StatelessWidget {
  final bool _obscureText = false;


  String hint;
  Icon? prefixIcon;
  Icon? suffixIcon;
  IconButton? iconButton;
  bool isPassWord;
  Widget? togglePassIcon;
  int? maxLines;
  TextEditingController? controller;
  OnChanged? onChanged;
  OnValidator validator;
  CustomTextfield({
    super.key,
    required this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.iconButton,
    this.isPassWord = false,
    this.togglePassIcon,
    this.maxLines,
    this.controller,
    this.onChanged,
    this.validator,

    });


    
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      onChanged: onChanged,
      obscureText: isPassWord ? !_obscureText : _obscureText,
      maxLines: maxLines ?? 1,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: prefixIcon,
        suffixIcon: isPassWord
            ? togglePassIcon
            : suffixIcon,
      ),
    );
  }
 
}
