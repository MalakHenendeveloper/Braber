import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/Core/Widget/ShimmerLoading.dart';
import 'package:braber/ui/AdminPage/Cubit/AdminPageState.dart';
import 'package:braber/ui/AdminPage/Cubit/AdminPageViewModel.dart';
import 'package:braber/ui/AdminPage/ItemAdmin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class Adminscreen extends StatelessWidget {
  Adminscreen({super.key});
  var viewmodel = AdminPageViewModel();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.darkBg,
        body: BlocBuilder<AdminPageViewModel, AdminPageState>(
            bloc: viewmodel..getbookings(),
            builder: (context, state) {
              if (state is AdminPageLoading) {
                return _buildLoadingState();
              } else if (state is AdminPageSuccess) {
                return _buildSuccessState(state);
              } else if (state is AdminPageError) {
                return Center(
                  child: Text(
                    "Error loading bookings",
                    style: AppTheme.bodyText.copyWith(color: AppColors.error),
                  ),
                );
              }
              return Container();
            }));
  }

  Widget _buildLoadingState() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerLoading(width: 150.w, height: 24.h),
          SizedBox(height: 20.h),
          ...List.generate(
            5,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: 15.h),
              child: const ShimmerListItem(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessState(AdminPageSuccess state) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInDown(
            child: Text(
              'All Bookings',
              style: AppTheme.heading1.copyWith(fontSize: 28.sp),
            ),
          ),
          SizedBox(height: 10.h),
          FadeInDown(
            delay: const Duration(milliseconds: 100),
            child: Text(
              '${state.book.length} total bookings',
              style: AppTheme.caption.copyWith(fontSize: 14.sp),
            ),
          ),
          SizedBox(height: 20.h),
          ...List.generate(
            state.book.length,
            (index) => FadeInUp(
              delay: Duration(milliseconds: 150 + (index * 50)),
              child: Itemadmin(
                books: state.book[index],
                index: index,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
