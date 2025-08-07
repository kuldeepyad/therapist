import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../styles/app_colors.dart';
class CustomInputText extends StatefulWidget {
  const CustomInputText({
    super.key,
    required this.hint,
    // required this.preFixIcon,
    required this.keyboardType,
    this.maxLength,
    this.controller,
    this.validator,
    this.obscureText = false,
    required this.textStyle,
  });

  final String hint;
  // final Icon preFixIcon;
  final TextInputType keyboardType;
  final int? maxLength;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextStyle textStyle;

  @override
  _CustomInputTextState createState() => _CustomInputTextState();
}

class _CustomInputTextState extends State<CustomInputText> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  void _togglePasswordView() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: TextFormField(
        obscureText: _obscureText,
        controller: widget.controller,
        validator: widget.validator,
        keyboardType: widget.keyboardType,
        maxLength: widget.maxLength,
        style: const TextStyle(color: AppColors.blackDarkColour, fontSize: 18),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: const TextStyle(color: AppColors.blackDarkColour, fontSize: 18),
          // prefixIcon: widget.preFixIcon,
          fillColor: Colors.transparent,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0.r),
            borderSide:  BorderSide(color: AppColors.blackDarkColour, width: 1.w), // Default border
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0.r),
            borderSide:  BorderSide(color: AppColors.blackDarkColour, width: 1.w), // Enabled border
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0.r),
            borderSide:  BorderSide(color: AppColors.blackDarkColour, width: 2.w), // Focused border
          ),
          suffixIcon: widget.obscureText
              ? GestureDetector(
            onTap: _togglePasswordView,
            child: Padding(
              padding: const EdgeInsets.all(11.0),
              child: Icon(
                _obscureText ? Icons.visibility_off : Icons.visibility,
                color: AppColors.blackDarkColour,
                size: 22.h,
              ),
            ),
          )
              : null,
          contentPadding: EdgeInsets.symmetric(vertical: 18.h),
        ),
      ),
    );
  }
}