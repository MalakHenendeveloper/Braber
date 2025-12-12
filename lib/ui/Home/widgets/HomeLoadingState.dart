import 'package:braber/Core/Widget/ShimmerLoading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeLoadingState extends StatelessWidget {
  const HomeLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 60.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header loading
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerLoading(width: 80.w, height: 16.h),
                  SizedBox(height: 8.h),
                  ShimmerLoading(width: 120.w, height: 20.h),
                ],
              ),
              ShimmerLoading(
                width: 50.w,
                height: 50.h,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          const Divider(color: Colors.blueGrey),
          SizedBox(height: 10.h),
          ShimmerLoading(width: 100.w, height: 20.h),
          SizedBox(height: 10.h),
          // Grid loading
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: 6,
              itemBuilder: (context, i) => const ShimmerServiceCard(),
            ),
          ),
        ],
      ),
    );
  }
}
