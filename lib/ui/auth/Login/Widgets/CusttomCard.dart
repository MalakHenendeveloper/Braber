import 'package:animate_do/animate_do.dart';
import 'package:braber/Core/Routes/Routes.dart';
import 'package:braber/Core/Widget/AnimatedButton.dart';
import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Widget/CusttomTextField.dart';
import 'package:braber/Core/Widget/CustomToast.dart';
import 'package:braber/Core/Widget/LoadingDialog.dart';
import 'package:braber/Core/Widget/custtomText.dart';
import 'package:braber/Core/injectable/injectable.dart';
import 'package:braber/ui/auth/Login/cubit/LoginState.dart';
import 'package:braber/ui/auth/Login/cubit/LoginViewModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Logincard extends StatelessWidget {
  Logincard({super.key});
  var viewmodel = getIt<LoginViewModel>();
  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginViewModel, LoginState>(
      bloc: viewmodel,
      listener: (context, state) {
        if (state is LoginLoading) {
          LoadingDialog.show(context);
        } else if (state is LoginSuccess) {
          LoadingDialog.hide(context);
          CustomToast.show(context,
              message: 'Welcome !', type: ToastType.success);
          Future.delayed(Duration(seconds: 3), () {
            Navigator.pushNamed(context, AppRoutes.home);
          });
        } else if (state is LoginError) {
          LoadingDialog.hide(context);
          CustomToast.show(context,
              message: state.fauilers.errormassage, type: ToastType.error);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Custtomtext(
                  text: 'Email',
                  fontSize: 16.sp,
                  color: AppColors.primaryOrange,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 8.h),
                Custtomtextfield(
                  hint: 'Enter your email',
                  icon: Icons.mail_outline,
                  controller: viewmodel.email,
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Custtomtext(
                  text: 'Password',
                  fontSize: 16.sp,
                  color: AppColors.primaryOrange,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 8.h),
                Custtomtextfield(
                  hint: 'Enter your password',
                  icon: Icons.lock_outline,
                  obscure: true,
                  controller: viewmodel.password,
                ),
              ],
            ),
          ),
          FadeInUp(
            delay: const Duration(milliseconds: 400),
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 10.h),
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          FadeInUp(
            delay: const Duration(milliseconds: 500),
            child: AnimatedButton(
              text: 'Sign In',
              onPressed: () {
                viewmodel.login();
              },
              width: double.infinity,
            ),
          ),
          SizedBox(height: 20.h),
          FadeInUp(
            delay: const Duration(milliseconds: 600),
            child: TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.admin);
              },
              child: Text(
                'Login as Admin',
                style: TextStyle(
                  color: AppColors.primaryOrange,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const Spacer(),
          FadeInUp(
            delay: const Duration(milliseconds: 700),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account? ",
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 14.sp,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.signup);
                  },
                  child: Text(
                    'Sign Up',
                    style: TextStyle(
                      color: AppColors.primaryOrange,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
