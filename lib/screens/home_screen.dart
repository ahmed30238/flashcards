import 'dart:io'; // أضفت هذه الاستيراد

import 'package:flashcards/screens/lisr_detail_screen.dart';
import 'package:flashcards/services/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/list_model.dart';
import '../services/storage_service.dart';
import '../theme/colors.dart';
import 'add_edit_list_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  late String _currentUserId;
  List<AppList> _userLists = [];
  int _currentListIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final userId = StorageService.getCurrentUser();
    if (userId != null) {
      setState(() {
        _currentUserId = userId;
        _userLists = StorageService.getUserLists(userId);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.background,
      appBar: AppBar(
        backgroundColor: MainColors.primary,
        foregroundColor: MainColors.onPrimary,
        title: Text(
          'قوائمي',
          style: TextStyle(
            color: MainColors.onPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        elevation: 0,
        actions: [
          Container(
            margin: EdgeInsets.only(left: 8.w),
            decoration: BoxDecoration(
              color: MainColors.onPrimary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: IconButton(
              icon: Icon(
                Icons.logout,
                color: MainColors.onPrimary,
                size: 20.sp,
              ),
              onPressed: () async {
                await StorageService.logout();
                if (mounted) {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen())
                  );
                }
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          if (_userLists.isNotEmpty)
            Container(
              margin: EdgeInsets.all(16.w),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: MainColors.surface2,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: MainColors.primary.withValues(alpha: 0.1),
                    blurRadius: 10.r,
                    offset: Offset(0, 2.h),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'القائمة الحالية',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: MainColors.muted,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: MainColors.primary,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      '${_currentListIndex + 1} / ${_userLists.length}',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(
                        color: MainColors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Lists PageView
          Expanded(
            child: _userLists.isEmpty
                ? Container(
              width: double.infinity,
              padding: EdgeInsets.all(32.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120.w,
                    height: 120.w,
                    decoration: BoxDecoration(
                      color: MainColors.primaryLight,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.list_alt,
                      size: 60.sp,
                      color: MainColors.primary,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'لا توجد قوائم',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: MainColors.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'ابدأ بإضافة قائمة جديدة لتنظيم بطاقاتك',
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: MainColors.muted),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32.h),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AddEditListScreen()),
                      );
                      _loadUserData();
                    },
                    icon: Icon(
                      Icons.add,
                      color: MainColors.onPrimary,
                      size: 18.sp,
                    ),
                    label: Text(
                      'إضافة قائمة جديدة',
                      style: TextStyle(
                        color: MainColors.onPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MainColors.primary,
                      foregroundColor: MainColors.onPrimary,
                      padding: EdgeInsets.symmetric(
                        horizontal: 32.w,
                        vertical: 16.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                  ),
                ],
              ),
            )
                : PageView.builder(
              itemCount: _userLists.length,
              onPageChanged: (index) {
                setState(() {
                  _currentListIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final list = _userLists[index];

                return GestureDetector(
                  onTap: () {
                    if(list.audioPath != null && list.audioPath!.isNotEmpty) {
                      AudioService.playRecording(list.audioPath!);
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.all(16.w),
                    child: Card(
                      elevation: 4,
                      color: MainColors.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Container(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // List Image or Icon
                            if (list.imagePath != null && list.imagePath!.isNotEmpty)
                              Container(
                                width: 120.w,
                                height: 120.w,
                                margin: EdgeInsets.only(bottom: 16.h),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r),
                                  border: Border.all(
                                    color: MainColors.primary.withValues(alpha: 0.2),
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20.r),
                                  child: Image.file(
                                    File(list.imagePath!),
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        decoration: BoxDecoration(
                                          color: MainColors.primary.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(20.r),
                                        ),
                                        child: Icon(
                                          Icons.list_alt,
                                          color: MainColors.primary,
                                          size: 50.sp,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              )
                            else
                              Container(
                                width: 100.w,
                                height: 100.w,
                                decoration: BoxDecoration(
                                  color: MainColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Icon(
                                  Icons.list_alt,
                                  color: MainColors.primary,
                                  size: 50.sp,
                                ),
                              ),

                            SizedBox(height: 16.h),

                            // Audio Indicator
                            if (list.audioPath != null && list.audioPath!.isNotEmpty)
                              Container(
                                margin: EdgeInsets.only(bottom: 8.h),
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                decoration: BoxDecoration(
                                  color: MainColors.primaryLight,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.audiotrack,
                                      color: MainColors.primary,
                                      size: 16.sp,
                                    ),
                                    SizedBox(width: 4.w),
                                    GestureDetector(
                                      onTap: () {
                                        AudioService.playRecording(list.audioPath!);
                                      },
                                      child: Text(
                                        'يوجد تسجيل صوتي',
                                        style: TextStyle(
                                          color: MainColors.primary,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            SizedBox(height: 8.h),

                            // List Title
                            Text(
                              list.name,
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: MainColors.onSurface,
                              ),
                              textAlign: TextAlign.center,
                            ),

                            SizedBox(height: 8.h),

                            // List Description
                            if (list.description != null && list.description!.isNotEmpty)
                              Text(
                                list.description!,
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(color: MainColors.muted),
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),

                            SizedBox(height: 24.h),

                            // Action Buttons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                // View Cards Button
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => ListDetailScreen(list: list),
                                        ),
                                      );
                                      _loadUserData();
                                    },
                                    icon: Icon(
                                      Icons.style,
                                      color: MainColors.onPrimary,
                                      size: 18.sp,
                                    ),
                                    label: Text(
                                      'عرض البطاقات',
                                      style: TextStyle(
                                        color: MainColors.onPrimary,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: MainColors.primary,
                                      foregroundColor: MainColors.onPrimary,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16.w,
                                        vertical: 12.h,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16.r),
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(width: 12.w),

                                // Edit Button
                                Container(
                                  decoration: BoxDecoration(
                                    color: MainColors.warning.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                  child: IconButton(
                                    icon: Icon(
                                      Icons.edit,
                                      color: MainColors.warning,
                                      size: 20.sp,
                                    ),
                                    onPressed: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => AddEditListScreen(list: list),
                                        ),
                                      );
                                      _loadUserData();
                                    },
                                  ),
                                ),

                                SizedBox(width: 8.w),

                                // Delete Button
                                Container(
                                  decoration: BoxDecoration(
                                    color: MainColors.error.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                  child: IconButton(
                                    icon: Icon(
                                      Icons.delete,
                                      color: MainColors.error,
                                      size: 20.sp,
                                    ),
                                    onPressed: () async {
                                      final shouldDelete = await showDialog<bool>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text('تأكيد الحذف'),
                                          content: Text('هل تريد حذف قائمة "${list.name}"؟'),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(context, false),
                                              child: const Text('إلغاء'),
                                            ),
                                            TextButton(
                                              onPressed: () => Navigator.pop(context, true),
                                              child: const Text('حذف'),
                                            ),
                                          ],
                                        ),
                                      );

                                      if (shouldDelete == true) {
                                        await StorageService.deleteList(list.id);
                                        _loadUserData();
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Navigation hint
          if (_userLists.isNotEmpty)
            Container(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.swipe, color: MainColors.muted, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    'اسحب للانتقال بين القوائم',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: MainColors.muted),
                  ),
                ],
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddEditListScreen()),
          );
          _loadUserData();
        },
        backgroundColor: MainColors.accent,
        foregroundColor: MainColors.onPrimary,
        child: Icon(Icons.add, size: 24.sp),
      ),
    );
  }
}