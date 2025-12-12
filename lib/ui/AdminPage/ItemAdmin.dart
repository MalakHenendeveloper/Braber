import 'package:animate_do/animate_do.dart';
import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/Core/Widget/custtomText.dart';
import 'package:braber/data/model/Booking.dart';

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class Itemadmin extends StatelessWidget {
  Itemadmin({super.key, required this.books, this.index = 0});

  Booking books;
  final int index;
  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      delay: Duration(milliseconds: index * 100),
      child: Container(
        margin:
            EdgeInsets.only(top: 10.h, left: 15.w, right: 15.w, bottom: 10.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: AppTheme.cardShadow,
          border: Border.all(color: AppColors.primaryOrange.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    books.nameservice ?? 'Service',
                    style: TextStyle(
                      color: AppColors.primaryOrange,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Text(
                    books.time ?? 'Time',
                    style: TextStyle(
                      color: AppColors.primaryOrange,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15.h),
            _buildInfoRow(Icons.person, books.name ?? 'Client Name'),
            SizedBox(height: 10.h),
            _buildInfoRow(Icons.calendar_today, books.date ?? 'Date'),
            SizedBox(height: 20.h),
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryOrange.withOpacity(0.4),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    'Mark as Done',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textGrey, size: 18.sp),
        SizedBox(width: 10.w),
        Text(
          text,
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
