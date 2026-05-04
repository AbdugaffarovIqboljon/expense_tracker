import 'package:expense_tracker/features/auth/presentation/views/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const List<Map<String, String>> _languages = [
  {'code': 'uz', 'name': 'Oʻzbek', 'flag': '🇺🇿'},
  {'code': 'ru', 'name': 'Русский', 'flag': '🇷🇺'},
  {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
];

class ChooseLanguageScreen extends StatefulWidget {
  const ChooseLanguageScreen({super.key});

  @override
  State<ChooseLanguageScreen> createState() => _ChooseLanguageScreenState();
}

class _ChooseLanguageScreenState extends State<ChooseLanguageScreen> {
  final ValueNotifier<String> _selectedLanguage = ValueNotifier('ru');

  @override
  void dispose() {
    _selectedLanguage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Добро пожаловать',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Выберите язык, чтобы продолжить',
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _languages.map((lang) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: GestureDetector(
                            onTap: () =>
                                _selectedLanguage.value = lang['code']!,
                            child: ValueListenableBuilder<String>(
                              valueListenable: _selectedLanguage,
                              builder: (context, selected, child) {
                                final isSelected = selected == lang['code'];
                                if (isSelected) {
                                  return Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: const Color(0x214BA9EF),
                                      border: Border.all(
                                        color: const Color(0xFF4BA9EF),
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      lang['flag']!,
                                      style: const TextStyle(fontSize: 40),
                                    ),
                                  );
                                } else {
                                  return Text(
                                    lang['flag']!,
                                    style: const TextStyle(fontSize: 40),
                                  );
                                }
                              },
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    ValueListenableBuilder<String>(
                      valueListenable: _selectedLanguage,
                      builder: (context, selected, child) {
                        final name = _languages.firstWhere(
                            (lang) => lang['code'] == selected)['name'];
                        return Text(
                          name!,
                          style: const TextStyle(fontSize: 18),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 32.0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OnboardingScreen(),
                        ),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF4BA9EF),
                      foregroundColor: Color(0xFFFFFFFF),
                      elevation: 0,
                      shadowColor: Colors.transparent,
                      minimumSize: Size(double.infinity, 52.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Продолжить',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFFFFFFFF),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
