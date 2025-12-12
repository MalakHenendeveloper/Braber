import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/Core/Widget/CustomToast.dart';
import 'package:braber/Core/Widget/LoadingDialog.dart';
import 'package:braber/Core/injectable/injectable.dart';
import 'package:braber/ui/AdminPage/ManageBarbers/Cubit/ManageBarbersState.dart';
import 'package:braber/ui/AdminPage/ManageBarbers/Cubit/ManageBarbersViewModel.dart';
import 'package:braber/ui/AdminPage/ManageBarbers/AddBarberScreen.dart';
import 'package:braber/ui/AdminPage/ManageBarbers/EditBarberScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class ManageBarbersScreen extends StatelessWidget {
  ManageBarbersScreen({super.key});

  final viewModel = getIt<ManageBarbersViewModel>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text('Manage Barbers', style: AppTheme.heading2),
        backgroundColor: AppColors.primaryBrown,
        iconTheme: IconThemeData(color: AppColors.primaryOrange),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddBarberScreen()),
          ).then((_) => viewModel.loadBarbers());
        },
        backgroundColor: AppColors.primaryOrange,
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: BlocProvider(
        create: (context) => viewModel..loadBarbers(),
        child: BlocConsumer<ManageBarbersViewModel, ManageBarbersState>(
          listener: (context, state) {
            if (state is BarbersLoading) {
              LoadingDialog.show(context);
            } else {
              LoadingDialog.hide(context);
            }

            if (state is BarberOperationSuccess) {
              CustomToast.show(context,
                  message: state.message, type: ToastType.success);
            } else if (state is BarbersError) {
              CustomToast.show(context,
                  message: state.message, type: ToastType.error);
            }
          },
          builder: (context, state) {
            if (state is BarbersLoaded) {
              if (state.barbers.isEmpty) {
                return Center(
                  child: Text(
                    'No barbers found',
                    style:
                        TextStyle(color: AppColors.textGrey, fontSize: 18.sp),
                  ),
                );
              }
              return ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: state.barbers.length,
                itemBuilder: (context, index) {
                  final barber = state.barbers[index];
                  return FadeInUp(
                    delay: Duration(milliseconds: index * 100),
                    child: Container(
                      margin: EdgeInsets.only(bottom: 16.h),
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: AppTheme.cardShadow,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30.r,
                            backgroundColor: AppColors.primaryBrown,
                            backgroundImage: barber.imageUrl != null
                                ? NetworkImage(barber.imageUrl!)
                                : null,
                            child: barber.imageUrl == null
                                ? Icon(Icons.person,
                                    color: AppColors.primaryOrange)
                                : null,
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  barber.name ?? 'Unknown',
                                  style: TextStyle(
                                    color: AppColors.textWhite,
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${barber.experienceYears ?? 0} Years Exp.',
                                  style: TextStyle(
                                    color: AppColors.textGrey,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.edit, color: AppColors.info),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      EditBarberScreen(barber: barber),
                                ),
                              ).then((_) => viewModel.loadBarbers());
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: AppColors.error),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  backgroundColor: AppColors.cardBg,
                                  title: Text('Delete Barber',
                                      style: TextStyle(
                                          color: AppColors.textWhite,
                                          fontWeight: FontWeight.bold)),
                                  content: Text(
                                      'Are you sure you want to delete ${barber.name}?',
                                      style:
                                          TextStyle(color: AppColors.textGrey)),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('Cancel',
                                          style: TextStyle(
                                              color: AppColors.textGrey)),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        viewModel.deleteBarber(barber.id!);
                                      },
                                      child: Text('Delete',
                                          style: TextStyle(
                                              color: AppColors.error)),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
