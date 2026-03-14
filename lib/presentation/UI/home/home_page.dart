import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qsystems/presentation/UI/home/widget/task_card.dart';

import '../../../base/utils/app_color.dart';

@RoutePage()
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final ScrollController _mainScrollController = ScrollController();
  final ScrollController _discountScrollController = ScrollController();
  static const int _multiplier = 100;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _setupLoopingScroll());
  }

  void _setupLoopingScroll() {
    if (!mounted || !_discountScrollController.hasClients) {
      Future.delayed(const Duration(milliseconds: 100), _setupLoopingScroll);
      return;
    }
    _discountScrollController.jumpTo(0);
    _isInitialized = true;
    _discountScrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    if (!_isInitialized || !mounted || !_discountScrollController.hasClients) {
      return;
    }
    final position = _discountScrollController.position;
    if (position.pixels >= (6 * 170.w) * (_multiplier - 1)) {
      _discountScrollController.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _discountScrollController.removeListener(_handleScroll);
    _mainScrollController.dispose();
    _discountScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch the feature products provider (from FeatureProductNotifier)
    // final featureState = ref.watch(featureProductNotifierProvider);

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: AppBar(
        backgroundColor: AppColor.bgColor,
        leading: Image.asset('assets/png/q.system.png'),
        leadingWidth: 160.w,
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.search),
          //   onPressed: () => context.router.push(const NotificationRoute()),
          // ),
          // IconButton(
          //   icon: const Icon(Icons.notifications_none),
          //   onPressed: () => context.router.push(const NotificationRoute()),
          // ),
        ],
      ),
      body: Builder(
        builder: (context) {
          return SingleChildScrollView(
            controller: _mainScrollController,
            child: Container(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome Header
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi, Abiral Sangroula',
                          style: TextStyle(fontSize: 20.sp),
                        ),
                        Text(
                          'What are your plans for Today?',
                          style: TextStyle(
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        // Text(
                        //   'This platform is designed to revolutionize the way you organize and access your projects.',
                        //   style: TextStyle(
                        //     fontSize: 12.sp,
                        //     color: const Color(0xFF2C3E50),
                        //   ),
                        // ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Stats Row
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.eighteen_mp,
                            value: '3',
                            label: 'Total Projects',
                            color: const Color(0xFF4A9FD8),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.check_circle_outline,
                            value: '12',
                            label: 'Tasks Completed',
                            color: const Color(0xFF4CAF50),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.star_border,
                            value: '127',
                            label: 'Tasks in Progress',
                            color: const Color(0xFFAB47BC),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.local_fire_department_outlined,
                            value: '7 days',
                            label: 'Pending Tasks',
                            color: const Color(0xFFFF7043),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    TasksListSection(),
                  ],
                ),
              ),
            ),
          );

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Icon(icon, color: color, size: 20.w),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2C3E50),
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(fontSize: 10.sp, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard({
    required String title,
    required int lessons,
    required int hours,
    required double rating,
    required double progress,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF2C3E50),
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey, size: 20.w),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              _buildCourseInfo(Icons.play_circle_outline, '$lessons Lessons'),
              SizedBox(width: 16.w),
              _buildCourseInfo(Icons.access_time, '${hours}hrs left'),
              SizedBox(width: 16.w),
              Row(
                children: [
                  Icon(Icons.star, color: const Color(0xFFFFC107), size: 14.w),
                  SizedBox(width: 4.w),
                  Text(
                    rating.toString(),
                    style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Progress',
                    style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
                  ),
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: const Color(0xFFE0E0E0),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF7E57C2),
                  ),
                  minHeight: 6.h,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCourseInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14.w, color: Colors.grey[600]),
        SizedBox(width: 4.w),
        Text(
          text,
          style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
        ),
      ],
    );
  }
}
