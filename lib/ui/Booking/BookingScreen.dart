import 'package:braber/Core/injectable/injectable.dart';
import 'package:braber/Core/sources/Images.dart';
import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/Core/Widget/AnimatedButton.dart';
import 'package:braber/Core/Widget/AnimatedFadeInImage.dart';
import 'package:braber/Core/Widget/CustomToast.dart';
import 'package:braber/Core/Widget/LoadingDialog.dart';
import 'package:braber/data/datasource/FireStore.dart';
import 'package:braber/data/model/Booking.dart';
import 'package:braber/data/model/Services.dart';
import 'package:braber/ui/Booking/Cubit/BookingState.dart';
import 'package:braber/ui/Booking/Cubit/BookingViewModel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class BookingScreen extends StatefulWidget {
  BookingScreen({super.key, required this.view});
  ServicesModel view;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  var viewmodel = getIt<BookingViewModel>();
  var userid =
      FirebaseAuth.instance.currentUser?.uid ?? 'Vsob2kjDT3NOi6rXwwblKHRFIqj2';
  bool isLoading = false;
  bool isSuccess = false;
  bool isError = false;

  void _handleBooking() async {
    setState(() {
      // isLoading = true; // Removed local state
      // isSuccess = false;
      // isError = false;
    });

    LoadingDialog.show(context);

    try {
      var username = await FireStore.getuser(userid);
      var book = Booking(
        nameservice: widget.view.servicename ?? '',
        date:
            "${viewmodel.selectedDate.day}/${viewmodel.selectedDate.month}/${viewmodel.selectedDate.year}",
        name: username?.name ?? "error",
        time: viewmodel.date.format(context),
      );

      await viewmodel.Bookservices(book);

      setState(() {
        // isLoading = false;
      });
      LoadingDialog.hide(context);
    } catch (e) {
      setState(() {
        // isLoading = false;
        // isError = true;
      });
      LoadingDialog.hide(context);
      CustomToast.show(context,
          message: 'Something went wrong!', type: ToastType.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.darkBg,
        appBar: AppBar(
          backgroundColor: AppColors.primaryBrown,
          automaticallyImplyLeading: false,
          title: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.primaryOrange,
              )),
        ),
        body: BlocListener<BookingViewModel, BookingState>(
          bloc: viewmodel,
          listener: (context, state) {
            if (state is BookingSuccess) {
              CustomToast.show(context,
                  message: 'Booking Successful!', type: ToastType.success);
            } else if (state is BookingError) {
              CustomToast.show(context,
                  message: 'Error: ${state.fauilers.errormassage}',
                  type: ToastType.error);
            }
          },
          child: FadeInUp(
            duration: const Duration(milliseconds: 800),
            child: Container(
              margin: const EdgeInsets.all(10),
              child: Column(
                spacing: 15.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeInDown(
                    delay: const Duration(milliseconds: 200),
                    child: Text(
                      'Let\'s the\njourney Begin',
                      style: AppTheme.heading1.copyWith(fontSize: 28.sp),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Hero(
                    tag: 'service_${widget.view.servicename}',
                    child: ZoomIn(
                      delay: const Duration(milliseconds: 400),
                      child: ClipRRect(
                        borderRadius: AppTheme.cardRadius,
                        child: AnimatedFadeInImage(
                          imagePath: AppImages.discount,
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.cover,
                          isAsset: true,
                        ),
                      ),
                    ),
                  ),
                  FadeInLeft(
                    delay: const Duration(milliseconds: 600),
                    child: Text(
                      widget.view.servicename ?? '',
                      style: AppTheme.heading2,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  FadeInUp(
                    delay: const Duration(milliseconds: 700),
                    child: Container(
                      width: double.infinity,
                      height: 100.h,
                      decoration: BoxDecoration(
                        gradient: AppColors.cardGradient,
                        borderRadius: AppTheme.cardRadius,
                        boxShadow: AppTheme.cardShadow,
                      ),
                      child: Column(
                        spacing: 5.h,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 10.h),
                            child: Text(
                              'Set a Date',
                              style: AppTheme.heading3.copyWith(
                                color: AppColors.textWhite,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => viewmodel.showclander(context),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.calendar_month,
                                  color: AppColors.primaryOrange,
                                ),
                                Text(
                                  "${viewmodel.selectedDate.day}/${viewmodel.selectedDate.month}/${viewmodel.selectedDate.year}",
                                  style: TextStyle(
                                    fontSize: 22.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textWhite,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  FadeInUp(
                    delay: const Duration(milliseconds: 800),
                    child: Container(
                      width: double.infinity,
                      height: 100.h,
                      decoration: BoxDecoration(
                        gradient: AppColors.cardGradient,
                        borderRadius: AppTheme.cardRadius,
                        boxShadow: AppTheme.cardShadow,
                      ),
                      child: Column(
                        spacing: 5.h,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 10.h),
                            child: Text(
                              'Set a Time',
                              style: AppTheme.heading3.copyWith(
                                color: AppColors.textWhite,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => viewmodel.showtime(context),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.alarm,
                                  color: AppColors.primaryOrange,
                                ),
                                Text(
                                  "${viewmodel.date.format(context)}",
                                  style: TextStyle(
                                    fontSize: 22.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textWhite,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  FadeInUp(
                    delay: const Duration(milliseconds: 900),
                    child: AnimatedButton(
                      text: 'Book Now',
                      isLoading: isLoading,
                      isSuccess: isSuccess,
                      isError: isError,
                      onPressed: _handleBooking,
                      width: double.infinity,
                      icon: Icons.calendar_today,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
