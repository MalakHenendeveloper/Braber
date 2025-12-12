import 'package:animate_do/animate_do.dart';
import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/Core/sources/Images.dart';
import 'package:braber/data/model/Services.dart';
import 'package:braber/ui/Home/Cubit/HomeState.dart';
import 'package:braber/ui/Home/custtomcard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSuccessState extends StatelessWidget {
  final HomeSuccess state;
  final List<ServicesModel> services;

  const HomeSuccessState({
    super.key,
    required this.state,
    required this.services,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 60.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header مع Fade In Animation
          FadeInDown(
            duration: const Duration(seconds: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello,',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      state.user.name ?? 'Guest',
                      style: AppTheme.heading2.copyWith(fontSize: 20.sp),
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Image.asset(
                    AppImages.boy,
                    height: 50.h,
                    width: 50.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          FadeInLeft(
            duration: const Duration(milliseconds: 600),
            delay: const Duration(milliseconds: 200),
            child: Container(
              height: 2,
              decoration: BoxDecoration(
                gradient: AppColors.cardGradient,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          // Services Title
          FadeInLeft(
            duration: const Duration(milliseconds: 600),
            delay: const Duration(milliseconds: 300),
            child: Text(
              'Services',
              style: AppTheme.heading2,
            ),
          ),
          SizedBox(height: 10.h),
          // Services Grid
          Expanded(
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
              ),
              itemCount: services.length,
              itemBuilder: (context, i) {
                return Custtomcard(view: services[i], index: i);
              },
            ),
          ),
        ],
      ),
    );
  }
}
