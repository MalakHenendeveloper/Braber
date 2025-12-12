import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Custtomtextfield extends StatelessWidget {
  Custtomtextfield({
    super.key,
    required this.hint,
    this.obscure = false,
    required this.icon,
    this.controller,
    this.validator,
    this.keyboardType,
  });
  String hint;
  bool obscure;
  IconData icon;
  TextEditingController? controller;
  String? Function(String?)? validator;
  TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500),
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.grey.withOpacity(0.1),
      ),
    );
  }
}
