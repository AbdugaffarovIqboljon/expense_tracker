import 'package:expense_tracker/shared/widgets/auth_primary_textfield.dart';
import 'package:expense_tracker/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  final _isPasswordVisible = ValueNotifier<bool>(false);
  final _isButtonEnabled = ValueNotifier<bool>(false);

  // Create mask formatter for phone number
  final _phoneMaskFormatter = MaskTextInputFormatter(
    mask: '## ### ## ##',
    filter: {"#": RegExp(r'[0-9]')},
  );

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_updateButtonState);
    _passwordController.addListener(_updateButtonState);
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _isPasswordVisible.dispose();
    _isButtonEnabled.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    final phoneDigits = _phoneMaskFormatter.getUnmaskedText();
    final isValid =
        phoneDigits.length == 9 && _passwordController.text.length >= 5;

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
          label: 'Telefon raqami',
          hintText: '90 123 45 67',
          prefixText: "+998 ",
          keyboardType: TextInputType.phone,
          controller: _phoneController,
          inputFormatters: [_phoneMaskFormatter],
        ),
        SizedBox(height: 16.h),
        ValueListenableBuilder<bool>(
          valueListenable: _isPasswordVisible,
          builder: (context, isVisible, _) {
            return AuthPrimaryTextField(
              label: 'Parol',
              hintText: 'Parolingizni kiriting',
              isPassword: true,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              controller: _passwordController,
              obscureText: !isVisible,
              onVisibilityToggle: () {
                _isPasswordVisible.value = !isVisible;
              },
            );
          },
        ),
        SizedBox(height: 24.h),
        ValueListenableBuilder<bool>(
          valueListenable: _isButtonEnabled,
          builder: (context, isEnabled, _) {
            return PrimaryButton(
              text: 'Kirish',
              isEnabled: isEnabled,
              onPressed: () {
                // Handle login
              },
            );
          },
        ),
      ],
    );
  }
}
