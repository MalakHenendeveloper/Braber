import 'package:braber/Core/Theme/AppColors.dart';
import 'package:braber/Core/Theme/AppTheme.dart';
import 'package:braber/ui/AdminPage/AdminDashboardScreen.dart';
import 'package:braber/ui/AdminPage/Adminscreen.dart';
import 'package:braber/ui/AdminPage/ManageBarbers/ManageBarbersScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Main Admin Panel with Bottom Navigation
class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const AdminDashboardScreen(),
    Adminscreen(),
    ManageBarbersScreen(),
    const _ReportsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        children: [
          _screens[_currentIndex],
          Positioned(
            left: 20.w,
            right: 20.w,
            bottom: 20.h,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.cardBg.withOpacity(0.9),
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
                border: Border.all(
                  color: AppColors.primaryOrange.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30.r),
                child: BottomNavigationBar(
                  currentIndex: _currentIndex,
                  onTap: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  backgroundColor: Colors.transparent,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: AppColors.primaryOrange,
                  unselectedItemColor: Colors.grey,
                  selectedFontSize: 12.sp,
                  unselectedFontSize: 10.sp,
                  elevation: 0,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.dashboard_outlined),
                      activeIcon: Icon(Icons.dashboard),
                      label: 'Dashboard',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.calendar_today_outlined),
                      activeIcon: Icon(Icons.calendar_today),
                      label: 'Bookings',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.people_outline),
                      activeIcon: Icon(Icons.people),
                      label: 'Barbers',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.analytics_outlined),
                      activeIcon: Icon(Icons.analytics),
                      label: 'Reports',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Placeholder for Barber Management Screen
class _BarberManagementScreen extends StatelessWidget {
  const _BarberManagementScreen();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people,
            size: 80,
            color: AppColors.primaryOrange,
          ),
          SizedBox(height: 20.h),
          Text(
            'Barber Management',
            style: AppTheme.heading2,
          ),
          SizedBox(height: 10.h),
          Text(
            'Coming Soon',
            style: AppTheme.caption.copyWith(fontSize: 16.sp),
          ),
        ],
      ),
    );
  }
}

/// Placeholder for Reports Screen
class _ReportsScreen extends StatelessWidget {
  const _ReportsScreen();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.analytics,
            size: 80,
            color: AppColors.primaryOrange,
          ),
          SizedBox(height: 20.h),
          Text(
            'Reports & Analytics',
            style: AppTheme.heading2,
          ),
          SizedBox(height: 10.h),
          Text(
            'Coming Soon',
            style: AppTheme.caption.copyWith(fontSize: 16.sp),
          ),
        ],
      ),
    );
  }
}
