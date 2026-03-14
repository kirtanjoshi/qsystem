import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../base/utils/app_color.dart';
import '../../../gen/assets.gen.dart';
import '../../../navigation/app_router.gr.dart';
import '../../../navigation/arguments_route.dart';
// import '../home/sidebar_drawer.dart';

@RoutePage()
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      routes: const [HomeTab(), ProjectsTab(), NotificationTab(), UserTab()],
      transitionBuilder: (context, child, animation) {
        final tabsRouter = AutoTabsRouter.of(context);
        final activeTabRouter = tabsRouter.stackRouterOfIndex(
          tabsRouter.activeIndex,
        );
        final currentRoute = activeTabRouter?.current;
        final hideBottomNav =
            currentRoute?.meta[ArgumentsRoute.hideBottomNav] ?? false;

        return Scaffold(
          extendBody: true,
          // endDrawer: const AppSidebarDrawer(),
          body: child,
          bottomNavigationBar: hideBottomNav
              ? null
              : SafeArea(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6.r),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x0F000000),
                          offset: Offset(0, -6),
                          blurRadius: 72,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    margin: EdgeInsets.only(left: 16.w, right: 16.w),
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 12.h,
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildNavItem(
                          icon: Assets.svg.home,
                          isActive: tabsRouter.activeIndex == 0,
                          onTap: () => tabsRouter.setActiveIndex(0),
                        ),
                        _buildNavItem(
                          icon: Assets.svg.pieChart,
                          isActive: tabsRouter.activeIndex == 1,
                          onTap: () => tabsRouter.setActiveIndex(1),
                        ),
                        _buildNavItem(
                          icon: Assets.svg.done,
                          isActive: tabsRouter.activeIndex == 2,
                          onTap: () => tabsRouter.setActiveIndex(2),
                        ),
                        _buildNavItem(
                          icon: Assets.svg.notifications,
                          isActive: tabsRouter.activeIndex == 3,
                          onTap: () => tabsRouter.setActiveIndex(3),
                        ),
                        // _buildNavItem(
                        //   icon: Assets.svg.profile,
                        //   isActive: tabsRouter.activeIndex == 4,
                        //   onTap: () => tabsRouter.setActiveIndex(4),
                        // ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildNavItem({
    required String icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isActive ? Color(0xffF8F8FC) : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: SvgPicture.asset(
          icon,
          color: isActive ? Color(0xff333333) : AppColor.black400,
          width: 24.w,
          height: 24.h,
          placeholderBuilder: (context) =>
              Container(width: 24.w, height: 24.h, color: Colors.grey),
        ),
      ),
    );
  }
}
