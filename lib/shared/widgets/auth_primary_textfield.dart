import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthPrimaryTextField extends StatelessWidget {
  final TextInputAction textInputAction;
  final String label;
  final String hintText;
  final String? prefixText;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscureText;
  final VoidCallback? onVisibilityToggle;

  const AuthPrimaryTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.prefixText,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.inputFormatters,
    this.obscureText = false,
    this.onVisibilityToggle,
    this.textInputAction = TextInputAction.next,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 14.sp,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          textInputAction: textInputAction,
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          style: TextStyle(
            fontSize: 14.sp,
            color: const Color(0xFF282828),
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            prefixIcon: prefixText != null
                ? Container(
                    alignment: Alignment.center,
                    width: 56.w,
                    child: Text(
                      prefixText!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF282828),
                      ),
                    ),
                  )
                : null,
            prefixStyle: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF282828),
            ),
            hintText: hintText,
            hintStyle: TextStyle(
              color: Colors.grey[400],
              fontSize: 14.sp,
            ),
            suffixIcon: isPassword
                ? IconButton(
                    icon: SvgPicture.asset(
                      obscureText
                          ? "assets/icons/ic_eye_off.svg"
                          : "assets/icons/ic_eye_on.svg",
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF282828),
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: onVisibilityToggle,
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.grey[300]!,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.grey[300]!,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Color(0xFF7BC67E),
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 14.h,
            ),
          ),
        ),
      ],
    );
  }
}
