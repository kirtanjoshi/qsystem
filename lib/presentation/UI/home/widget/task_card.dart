import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum TaskStatus { inProgress, inReview }

enum TaskPriority { high, medium, low }

class TaskTag {
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const TaskTag({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });
}

class TaskModel {
  final String title;
  final TaskStatus status;
  final TaskPriority priority;
  final List<TaskTag> tags;
  final DateTime dueDate;

  const TaskModel({
    required this.title,
    required this.status,
    required this.priority,
    required this.tags,
    required this.dueDate,
  });
}

class _AppColors {
  static const background = Color(0xFFF5F6FA);
  static const cardBackground = Colors.white;
  static const titleText = Color(0xFF1A1D23);
  static const bodyText = Color(0xFF3D4250);
  static const subtleText = Color(0xFF8B8FA8);
  static const divider = Color(0xFFECEDF2);

  // Status chips
  static const inProgressBg = Color(0xFFFFF3E0);
  static const inProgressText = Color(0xFFE67E00);
  static const inReviewBg = Color(0xFFE8F5E9);
  static const inReviewText = Color(0xFF2E7D32);

  // Priority chips
  static const highBg = Color(0xFFFFEBEE);
  static const highText = Color(0xFFC62828);
  static const mediumBg = Color(0xFFE3F2FD);
  static const mediumText = Color(0xFF1565C0);
  static const lowBg = Color(0xFFF3E5F5);
  static const lowText = Color(0xFF6A1B9A);

  // Generic tag chips
  static const tagBg = Color(0xFFF0F1F5);
  static const tagText = Color(0xFF5A5E72);

  // Accent
  static const accent = Color(0xFF5B6CF9);
  static const calendarIcon = Color(0xFF8B8FA8);
}

TaskTag _statusTag(TaskStatus status) {
  switch (status) {
    case TaskStatus.inProgress:
      return const TaskTag(
        label: 'IN PROGRESS',
        backgroundColor: _AppColors.inProgressBg,
        textColor: _AppColors.inProgressText,
      );
    case TaskStatus.inReview:
      return const TaskTag(
        label: 'IN REVIEW',
        backgroundColor: _AppColors.inReviewBg,
        textColor: _AppColors.inReviewText,
      );
  }
}

TaskTag _priorityTag(TaskPriority priority) {
  switch (priority) {
    case TaskPriority.high:
      return const TaskTag(
        label: 'HIGH',
        backgroundColor: _AppColors.highBg,
        textColor: _AppColors.highText,
      );
    case TaskPriority.medium:
      return const TaskTag(
        label: 'MEDIUM',
        backgroundColor: _AppColors.mediumBg,
        textColor: _AppColors.mediumText,
      );
    case TaskPriority.low:
      return const TaskTag(
        label: 'LOW',
        backgroundColor: _AppColors.lowBg,
        textColor: _AppColors.lowText,
      );
  }
}

class _ChipLabel extends StatelessWidget {
  final TaskTag tag;

  const _ChipLabel({required this.tag});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: tag.backgroundColor,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Text(
        tag.label,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w700,
          color: tag.textColor,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class TaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback? onTap;

  const TaskCard({super.key, required this.task, this.onTap});

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day.toString().padLeft(2, '0')}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final statusChip = _statusTag(task.status);
    final priorityChip = _priorityTag(task.priority);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: 6.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: _AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: _AppColors.divider, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Title ──────────────────────────────
            Text(
              task.title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: _AppColors.bodyText,
                height: 1.45,
              ),
            ),

            SizedBox(height: 10.h),

            // ── Chips row ──────────────────────────
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: [
                _ChipLabel(tag: statusChip),
                _ChipLabel(tag: priorityChip),
                ...task.tags.map((t) => _ChipLabel(tag: t)),
              ],
            ),

            SizedBox(height: 10.h),

            // ── Due date ───────────────────────────
            Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 14.sp,
                  color: _AppColors.calendarIcon,
                ),
                SizedBox(width: 5.w),
                Text(
                  'Due: ${_formatDate(task.dueDate)}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: _AppColors.calendarIcon,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TasksListSection extends StatelessWidget {
  const TasksListSection({super.key});

  // Generic tag helper
  static TaskTag _genericTag(String label) => TaskTag(
    label: label,
    backgroundColor: _AppColors.tagBg,
    textColor: _AppColors.tagText,
  );

  static final List<TaskModel> _tasks = [
    TaskModel(
      title: 'remove from backlog test',
      status: TaskStatus.inProgress,
      priority: TaskPriority.high,
      tags: [_genericTag('STORY'), _genericTag('BREATHEFIT')],
      dueDate: DateTime(2026, 2, 4),
    ),
    TaskModel(
      title:
          '12/01 As an Athlete, I want to access advanced breathing exercises, so that I can enhance my lung capacity and oxygen efficiency.',
      status: TaskStatus.inReview,
      priority: TaskPriority.high,
      tags: [_genericTag('STORY'), _genericTag('BREATHEFIT')],
      dueDate: DateTime(2026, 2, 28),
    ),
    TaskModel(
      title:
          '12/03 As a Beginner, I want guided breathing exercises, so that I can build a strong fitness foundation.',
      status: TaskStatus.inReview,
      priority: TaskPriority.medium,
      tags: [_genericTag('STORY'), _genericTag('BREATHEFIT')],
      dueDate: DateTime(2026, 3, 15),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.all(16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ──────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'My Tasks',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: _AppColors.titleText,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: _AppColors.accent,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),

          // ── Task list ───────────────────────
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _tasks.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return TaskCard(
                task: _tasks[index],
                onTap: () {
                  // Navigate to task detail
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class MyTasksScreen extends StatelessWidget {
  const MyTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: const SingleChildScrollView(child: TasksListSection()),
        ),
      ),
    );
  }
}
