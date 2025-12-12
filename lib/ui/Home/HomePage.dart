import 'package:braber/Core/injectable/injectable.dart';
import 'package:braber/Core/sources/Images.dart';
import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/data/model/Services.dart';
import 'package:braber/ui/Home/Cubit/HomeState.dart';
import 'package:braber/ui/Home/Cubit/HomeViewModel.dart';
import 'package:braber/ui/Home/widgets/HomeLoadingState.dart';
import 'package:braber/ui/Home/widgets/HomeSuccessState.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});
  List<ServicesModel> view = [
    ServicesModel(images: AppImages.shaving, servicename: 'Classic Shaving'),
    ServicesModel(images: AppImages.hair, servicename: 'Hair Washing'),
    ServicesModel(images: AppImages.beard, servicename: 'Beard Trimming'),
    ServicesModel(images: AppImages.facials, servicename: 'Facials'),
    ServicesModel(images: AppImages.kids, servicename: 'Kids HairCutting'),
    ServicesModel(images: AppImages.cutting, servicename: 'Hair Cutting')
  ];
  var viewmodel = getIt<HomeViewModel>();
  final userId = FirebaseAuth.instance.currentUser?.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: BlocBuilder<HomeViewModel, HomeState>(
          bloc: viewmodel..getUser(userId ?? ""),
          builder: (context, state) {
            if (state is HomeLoading) {
              return const HomeLoadingState();
            } else if (state is HomeError) {
              return Center(
                child: Text(
                  state.fauilers.errormassage,
                  style: AppTheme.bodyText.copyWith(color: AppColors.error),
                ),
              );
            } else if (state is HomeSuccess) {
              return HomeSuccessState(state: state, services: view);
            }
            return Container();
          }),
    );
  }
}
