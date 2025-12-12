import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Widget/CusttomTextField.dart';
import 'package:braber/Core/Widget/custtomText.dart';
import 'package:braber/ui/auth/Login/Widgets/Appbar.dart';
import 'package:braber/ui/auth/Login/Widgets/CusttomCard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          const Appbar(),
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: 250.h),
            padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 30.h),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40.r),
                topRight: Radius.circular(40.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Logincard(),
          )
        ],
      ),
    );
  }
}
