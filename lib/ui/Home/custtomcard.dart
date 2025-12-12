import 'package:braber/Core/Routes/Routes.dart';
import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/Core/Widget/AnimatedFadeInImage.dart';
import 'package:braber/data/model/Services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class Custtomcard extends StatefulWidget {
  Custtomcard({super.key, required this.view, this.index = 0});
  ServicesModel view;
  final int index;

  @override
  State<Custtomcard> createState() => _CusttomcardState();
}

class _CusttomcardState extends State<Custtomcard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    // تأخير الأنيميشن بناءً على الـ index
    final delay = widget.index * 100;

    return FadeInUp(
      duration: const Duration(milliseconds: 600),
      delay: Duration(milliseconds: delay),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isHovered = true),
        onTapUp: (_) {
          setState(() => _isHovered = false);
          Future.delayed(const Duration(milliseconds: 100), () {
            Navigator.pushNamed(
              context,
              AppRoutes.booking,
              arguments: widget.view,
            );
          });
        },
        onTapCancel: () => setState(() => _isHovered = false),
        child: Hero(
          tag: 'service_${widget.view.servicename}',
          child: AnimatedScale(
            scale: _isHovered ? 0.95 : 1,
            duration: AppTheme.fastAnimation,
            curve: Curves.easeInOut,
            child: Container(
              height: 200.h,
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: AppColors.cardGradient,
                borderRadius: AppTheme.cardRadius,
                boxShadow:
                    _isHovered ? AppTheme.glowShadow : AppTheme.cardShadow,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // الصورة مع Fade In Animation
                  Expanded(
                    child: AnimatedFadeInImage(
                      imagePath: widget.view.images!,
                      width: double.infinity,
                      height: 100.h,
                      fit: BoxFit.contain,
                      isAsset: true,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  // النص مع تأثير
                  Text(
                    widget.view.servicename!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          offset: const Offset(0, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
