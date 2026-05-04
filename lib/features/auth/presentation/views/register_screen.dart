import 'package:expense_tracker/shared/widgets/auth_primary_textfield.dart';
import 'package:expense_tracker/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _familyController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _isPasswordVisible = ValueNotifier<bool>(false);
  final _isButtonEnabled = ValueNotifier<bool>(false);

  // Add phone mask formatter
  final _phoneMaskFormatter = MaskTextInputFormatter(
    mask: '## ### ## ##',
    filter: {"#": RegExp(r'[0-9]')},
  );

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_updateButtonState);
    _familyController.addListener(_updateButtonState);
    _phoneController.addListener(_updateButtonState);
    _passwordController.addListener(_updateButtonState);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _familyController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _isPasswordVisible.dispose();
    _isButtonEnabled.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    final phoneDigits = _phoneMaskFormatter.getUnmaskedText();
    final isValid = _nameController.text.isNotEmpty &&
        _familyController.text.isNotEmpty &&
        phoneDigits.length == 9 &&
        _passwordController.text.length >= 5;

    if (isValid != _isButtonEnabled.value) {
      _isButtonEnabled.value = isValid;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AuthPrimaryTextField(
          label: 'Ism',
          hintText: 'Diyora',
          controller: _nameController,
          keyboardType: TextInputType.name,
        ),
        SizedBox(height: 16.h),
        AuthPrimaryTextField(
          label: 'Familiya',
          hintText: 'Shomamatova',
          controller: _familyController,
          keyboardType: TextInputType.name,
        ),
        SizedBox(height: 16.h),
        AuthPrimaryTextField(
          label: 'Telefon raqami',
          hintText: '90 123 45 67',
          prefixText: '+998 ',
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          inputFormatters: [_phoneMaskFormatter],
        ),
        SizedBox(height: 16.h),
        ValueListenableBuilder<bool>(
          valueListenable: _isPasswordVisible,
          builder: (context, isVisible, _) {
            return AuthPrimaryTextField(
              label: 'Parol',
              hintText: 'Parolingizni kiriting',
              controller: _passwordController,
              isPassword: true,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              obscureText: !isVisible,
              onVisibilityToggle: () {
                _isPasswordVisible.value = !isVisible;
              },
            );
          },
        ),
        SizedBox(height: 32.h),
        ValueListenableBuilder<bool>(
          valueListenable: _isButtonEnabled,
          builder: (context, isEnabled, _) {
            return PrimaryButton(
              text: "Ro'yxatdan o'tish",
              isEnabled: isEnabled,
              onPressed: isEnabled
                  ? () {
                      // Handle sign up logic
                    }
                  : null,
            );
          },
        ),
      ],
    );
  }
}
