import 'package:expense_tracker/features/auth/presentation/views/login_screen.dart';
import 'package:expense_tracker/features/auth/presentation/views/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: SizedBox(
            // Set minimum height to screen height
            height: MediaQuery.of(context).size.height,
            child: Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 60.h,
                left: 16.w,
                right: 16.w,
                bottom: MediaQuery.of(context).padding.bottom + 16.h,
              ),
              child: Column(
                children: [
                  SizedBox(height: 0.05.sh),
                  Text(
                    'Ilova nomi',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF282828),
                    ),
                  ),
                  SizedBox(height: 21.h),
                  Container(
                    height: 48.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: TabBar(
                      labelPadding: EdgeInsets.symmetric(horizontal: 4.w),
                      padding:
                          EdgeInsets.symmetric(vertical: 4.w, horizontal: 0),
                      dividerColor: Colors.transparent,
                      indicator: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      labelColor: Colors.black,
                      unselectedLabelColor: const Color(0xFF8E8E93),
                      labelStyle: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      unselectedLabelStyle: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      tabs: [
                        Container(
                          height: 31.h,
                          alignment: Alignment.center,
                          child: const Text('Kirish'),
                        ),
                        Container(
                          height: 31.h,
                          alignment: Alignment.center,
                          child: const Text("Ro'yxatdan o'tish"),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Expanded(
                    child: TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        SingleChildScrollView(child: LoginScreen()),
                        SingleChildScrollView(child: SignUpScreen()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
