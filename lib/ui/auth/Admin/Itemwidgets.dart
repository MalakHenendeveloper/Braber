import 'package:animate_do/animate_do.dart';
import 'package:braber/Core/Routes/Routes.dart';
import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Widget/AnimatedButton.dart';
import 'package:braber/Core/Widget/CusttomTextField.dart';
import 'package:braber/Core/Widget/custtomText.dart';

import 'package:braber/ui/auth/Admin/Cubit/AdminState.dart';
import 'package:braber/ui/auth/Admin/Cubit/Adminviewmodel.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Admin extends StatelessWidget {
  Admin({super.key});
  var viewmodel = AdminViewModel();
  @override
  Widget build(BuildContext context) {
    return BlocListener<AdminViewModel, AdminState>(
      bloc: viewmodel,
      listener: (context, state) {
        if (state is AdminLoading) {
          CircularProgressIndicator();
        } else if (state is AdminSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Welcome !'),
          ));
          Future.delayed(Duration(seconds: 3), () {
            Navigator.pushNamed(context, AppRoutes.adminpage);
          });
        } else if (state is AdminError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(state.fauilers.errormassage),
          ));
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
                  icon: Icons.password_outlined,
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
                viewmodel.login(context);
              },
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }
}
