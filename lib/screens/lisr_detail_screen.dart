import 'dart:io';
import 'package:flashcards/services/audio_service.dart';
import 'package:flashcards/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/list_model.dart';
import '../services/storage_service.dart';
import '../models/card_model.dart';
import 'add_edit_card_screen.dart';

class ListDetailScreen extends StatefulWidget {
  final AppList list;

  const ListDetailScreen({super.key, required this.list});

  @override
  ListDetailScreenState createState() => ListDetailScreenState();
}

class ListDetailScreenState extends State<ListDetailScreen> {
  List<CardItem> _cards = [];
  int _currentCardIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  void _loadCards() {
    setState(() {
      _cards = StorageService.getListCards(widget.list.id);
      _currentCardIndex = 0; // إعادة التعيين إلى البطاقة الأولى
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.background,
      appBar: AppBar(
        backgroundColor: MainColors.primary,
        foregroundColor: MainColors.onPrimary,
        title: Text(
          widget.list.name,
          style: TextStyle(
            color: MainColors.onPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: MainColors.onPrimary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: MainColors.onPrimary,
              size: 20.sp,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: Column(
        children: [
          // List Info Header
          Container(
            width: double.infinity,
            margin: EdgeInsets.all(16.w),
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: MainColors.surface,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: MainColors.primary.withValues(alpha: 0.1),
                  blurRadius: 10.r,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        color: MainColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        Icons.list_alt,
                        color: MainColors.primary,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.list.name,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: MainColors.onSurface,
                            ),
                          ),
                          if (widget.list.description != null && widget.list.description!.isNotEmpty)
                            Text(
                              widget.list.description!,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: MainColors.muted),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: MainColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        '${_cards.length} بطاقة',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MainColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // Progress indicator
                    if (_cards.isNotEmpty)
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: MainColors.surface2,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          '${_currentCardIndex + 1} / ${_cards.length}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: MainColors.muted,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          // Cards PageView
          Expanded(
            child: _cards.isEmpty
                ? Container(
              width: double.infinity,
              padding: EdgeInsets.all(32.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      color: MainColors.primaryLight,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.style,
                      size: 50.sp,
                      color: MainColors.primary,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'لا توجد بطاقات',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: MainColors.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'ابدأ بإضافة بطاقات جديدة لهذه القائمة',
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: MainColors.muted),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32.h),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditCardScreen(list: widget.list),
                        ),
                      );
                      _loadCards();
                    },
                    icon: Icon(
                      Icons.add,
                      color: MainColors.onPrimary,
                      size: 18.sp,
                    ),
                    label: Text(
                      'إضافة بطاقة',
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
                : Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    itemCount: _cards.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentCardIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final card = _cards[index];
                      return GestureDetector(
                        onTap: () {
                          if(card.audioPath != null && card.audioPath!.isNotEmpty){
                            AudioService.playRecording(card.audioPath!);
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
                                  // Card Image
                                  Container(
                                    width: 200.w,
                                    height: 200.w,
                                    margin: EdgeInsets.only(bottom: 16.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20.r),
                                      border: Border.all(
                                        color: MainColors.primary.withValues(alpha: 0.2),
                                      ),
                                    ),
                                    child: card.imagePath != null
                                        ? ClipRRect(
                                      borderRadius: BorderRadius.circular(20.r),
                                      child: Image.file(
                                        File(card.imagePath!),
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            decoration: BoxDecoration(
                                              color: MainColors.primary.withValues(alpha: 0.1),
                                              borderRadius: BorderRadius.circular(20.r),
                                            ),
                                            child: Icon(
                                              Icons.image,
                                              color: MainColors.primary,
                                              size: 50.sp,
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                        : Container(
                                      decoration: BoxDecoration(
                                        color: MainColors.primary.withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(20.r),
                                      ),
                                      child: Icon(
                                        Icons.image,
                                        color: MainColors.primary,
                                        size: 50.sp,
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 16.h),

                                  // Audio Indicator
                                  if (card.audioPath != null && card.audioPath!.isNotEmpty)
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
                                          Text(
                                            'يوجد تسجيل صوتي',
                                            style: TextStyle(
                                              color: MainColors.primary,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                  SizedBox(height: 16.h),

                                  // Card Title
                                  Text(
                                    card.title,
                                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: MainColors.onSurface,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),

                                  SizedBox(height: 8.h),

                                  // Card Description
                                  if (card.description != null && card.description!.isNotEmpty)
                                    Text(
                                      card.description!,
                                      style: Theme.of(context).textTheme.bodyLarge
                                          ?.copyWith(color: MainColors.muted),
                                      textAlign: TextAlign.center,
                                      maxLines: 5,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                  SizedBox(height: 24.h),

                                  // Action Buttons
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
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
                                            size: 24.sp,
                                          ),
                                          onPressed: () async {
                                            await Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) => AddEditCardScreen(
                                                    list: widget.list,
                                                    card: card
                                                ),
                                              ),
                                            );
                                            _loadCards();
                                          },
                                        ),
                                      ),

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
                                            size: 24.sp,
                                          ),
                                          onPressed: () async {
                                            // Show confirmation dialog
                                            final shouldDelete = await showDialog<bool>(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                title: const Text('تأكيد الحذف'),
                                                content: Text('هل تريد حذف بطاقة "${card.title}"؟'),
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
                                              await StorageService.deleteCard(card.id);
                                              _loadCards();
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
                if (_cards.isNotEmpty)
                  Container(
                    padding: EdgeInsets.all(16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.swipe, color: MainColors.muted, size: 20.sp),
                        SizedBox(width: 8.w),
                        Text(
                          'اسحب للانتقال بين البطاقات',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: MainColors.muted),
                        ),
                      ],
                    ),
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
            MaterialPageRoute(
              builder: (_) => AddEditCardScreen(list: widget.list),
            ),
          );
          _loadCards();
        },
        backgroundColor: MainColors.accent,
        foregroundColor: MainColors.onPrimary,
        child: Icon(Icons.add, size: 24.sp),
      ),
    );
  }
}