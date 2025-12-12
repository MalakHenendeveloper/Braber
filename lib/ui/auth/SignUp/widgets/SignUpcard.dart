import 'dart:typed_data';

import 'package:animate_do/animate_do.dart';
import 'package:braber/Core/Routes/Routes.dart';
import 'package:braber/Core/Widget/AnimatedButton.dart';
import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Widget/CusttomTextField.dart';
import 'package:braber/Core/Widget/CustomToast.dart';
import 'package:braber/Core/Widget/LoadingDialog.dart';
import 'package:braber/Core/Widget/custtomText.dart';
import 'package:braber/Core/injectable/injectable.dart';
import 'package:braber/ui/auth/SignUp/cubit/SignUpViewModel.dart';
import 'package:braber/ui/auth/SignUp/cubit/SignUpstate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Signupcard extends StatelessWidget {
  Signupcard({super.key});
  var viewmodel = getIt<SignUpViewModel>();
  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpViewModel, SignupState>(
      bloc: viewmodel,
      listener: (context, state) {
        if (state is SignUpLoading) {
          LoadingDialog.show(context);
        } else if (state is SignUpError) {
          LoadingDialog.hide(context);
          CustomToast.show(context,
              message: 'Error ${state.fauilers.errormassage}!',
              type: ToastType.error);
        } else if (state is SignUpSuccess) {
          LoadingDialog.hide(context);
          CustomToast.show(context,
              message: 'Success , Register', type: ToastType.success);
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
                    text: 'Name',
                    color: AppColors.primaryOrange,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold),
                SizedBox(height: 8.h),
                Custtomtextfield(
                  hint: 'Enter your name',
                  icon: Icons.person,
                  controller: viewmodel.name,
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
                    text: 'Email',
                    color: AppColors.primaryOrange,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold),
                SizedBox(height: 8.h),
                Custtomtextfield(
                  hint: 'Enter your email',
                  icon: Icons.mail_outlined,
                  controller: viewmodel.email,
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          FadeInUp(
            delay: const Duration(milliseconds: 400),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Custtomtext(
                    text: 'Password',
                    color: AppColors.primaryOrange,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold),
                SizedBox(height: 8.h),
                Custtomtextfield(
                  hint: 'Enter your password',
                  icon: Icons.password_outlined,
                  obscure: true,
                  controller: viewmodel.password,
                ),
                SizedBox(height: 5.h),
                Text(
                  'Must be at least 6 characters',
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 12.sp,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 40.h),
          FadeInUp(
            delay: const Duration(milliseconds: 500),
            child: AnimatedButton(
              text: 'Sign Up',
              onPressed: () {
                if (viewmodel.password.text.length < 6) {
                  CustomToast.show(context,
                      message: 'Password must be at least 6 characters!',
                      type: ToastType.warning);
                  return;
                }
                viewmodel.Signup();
              },
              width: double.infinity,
            ),
          ),
          const Spacer(),
          FadeInUp(
            delay: const Duration(milliseconds: 600),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account? ',
                  style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.login);
                  },
                  child: Text(
                    'Sign In',
                    style: TextStyle(
                        color: AppColors.primaryOrange,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold),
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
