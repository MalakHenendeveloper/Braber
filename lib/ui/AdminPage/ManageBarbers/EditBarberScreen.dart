import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/Core/Widget/AnimatedButton.dart';
import 'package:braber/Core/Widget/CusttomTextField.dart';
import 'package:braber/Core/Widget/CustomToast.dart';
import 'package:braber/Core/Widget/LoadingDialog.dart';
import 'package:braber/Core/Widget/custtomText.dart';
import 'package:braber/Core/injectable/injectable.dart';
import 'package:braber/data/model/Barber.dart';
import 'package:braber/ui/AdminPage/ManageBarbers/Cubit/ManageBarbersState.dart';
import 'package:braber/ui/AdminPage/ManageBarbers/Cubit/ManageBarbersViewModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class EditBarberScreen extends StatefulWidget {
  final BarberModel barber;
  const EditBarberScreen({super.key, required this.barber});

  @override
  State<EditBarberScreen> createState() => _EditBarberScreenState();
}

class _EditBarberScreenState extends State<EditBarberScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _experienceController;
  final viewModel = getIt<ManageBarbersViewModel>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.barber.name);
    _phoneController = TextEditingController(text: widget.barber.phone);
    _experienceController =
        TextEditingController(text: widget.barber.experienceYears?.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text('Edit Barber', style: AppTheme.heading2),
        backgroundColor: AppColors.primaryBrown,
        iconTheme: IconThemeData(color: AppColors.primaryOrange),
      ),
      body: BlocListener<ManageBarbersViewModel, ManageBarbersState>(
        bloc: viewModel,
        listener: (context, state) {
          if (state is BarbersLoading) {
            LoadingDialog.show(context);
          } else {
            LoadingDialog.hide(context);
          }

          if (state is BarberOperationSuccess) {
            CustomToast.show(context,
                message: state.message, type: ToastType.success);
            Navigator.pop(context);
          } else if (state is BarbersError) {
            CustomToast.show(context,
                message: state.message, type: ToastType.error);
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeInDown(
                  child: Center(
                    child: Stack(
                      children: [
                        Container(
                          width: 120.w,
                          height: 120.w,
                          decoration: BoxDecoration(
                            color: AppColors.cardBg,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppColors.primaryOrange, width: 2),
                            boxShadow: AppTheme.cardShadow,
                            image: widget.barber.imageUrl != null
                                ? DecorationImage(
                                    image:
                                        NetworkImage(widget.barber.imageUrl!),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: widget.barber.imageUrl == null
                              ? Icon(Icons.person,
                                  size: 60.sp, color: AppColors.textGrey)
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.all(8.w),
                            decoration: BoxDecoration(
                              color: AppColors.primaryOrange,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.camera_alt,
                                color: Colors.white, size: 20.sp),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
                FadeInUp(
                  delay: Duration(milliseconds: 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Custtomtext(
                          text: 'Full Name',
                          color: AppColors.primaryOrange,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold),
                      SizedBox(height: 8.h),
                      Custtomtextfield(
                        hint: 'Enter barber name',
                        icon: Icons.person_outline,
                        controller: _nameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter name';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                FadeInUp(
                  delay: Duration(milliseconds: 200),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Custtomtext(
                          text: 'Phone Number',
                          color: AppColors.primaryOrange,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold),
                      SizedBox(height: 8.h),
                      Custtomtextfield(
                        hint: 'Enter phone number',
                        icon: Icons.phone_outlined,
                        controller: _phoneController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter phone number';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                FadeInUp(
                  delay: Duration(milliseconds: 300),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Custtomtext(
                          text: 'Experience (Years)',
                          color: AppColors.primaryOrange,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold),
                      SizedBox(height: 8.h),
                      Custtomtextfield(
                        hint: 'e.g. 5',
                        icon: Icons.work_outline,
                        controller: _experienceController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter experience';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40.h),
                FadeInUp(
                  delay: Duration(milliseconds: 400),
                  child: AnimatedButton(
                    text: 'Update Barber',
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final updatedBarber = BarberModel(
                          id: widget.barber.id,
                          name: _nameController.text,
                          phone: _phoneController.text,
                          experienceYears:
                              int.tryParse(_experienceController.text) ?? 0,
                          rating: widget.barber.rating,
                          isAvailable: widget.barber.isAvailable,
                          imageUrl: widget.barber.imageUrl,
                        );
                        viewModel.updateBarber(updatedBarber);
                      }
                    },
                    width: double.infinity,
                    icon: Icons.save,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
