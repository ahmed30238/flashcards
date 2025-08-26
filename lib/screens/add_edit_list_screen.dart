import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uuid/uuid.dart';
import '../services/storage_service.dart';
import '../services/image_service.dart';
import '../services/audio_service.dart';
import '../models/list_model.dart';
import '../theme/colors.dart';
import 'dart:io';

class AddEditListScreen extends StatefulWidget {
  final AppList? list;

  const AddEditListScreen({super.key, this.list});

  @override
  AddEditListScreenState createState() => AddEditListScreenState();
}

class AddEditListScreenState extends State<AddEditListScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _imagePath;
  String? _audioPath;
  bool _isRecording = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.list != null) {
      _nameController.text = widget.list!.name;
      _descriptionController.text = widget.list!.description ?? '';
      _imagePath = widget.list!.imagePath;
      _audioPath = widget.list!.audioPath;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.list != null;

    return Scaffold(
      backgroundColor: MainColors.background,
      appBar: AppBar(
        backgroundColor: MainColors.primary,
        foregroundColor: MainColors.onPrimary,
        title: Text(
          isEditing ? 'تعديل القائمة' : 'إضافة قائمة جديدة',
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20.h),

              // Header with icon
              Container(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    // Display image if exists
                    if (_imagePath != null)
                      Container(
                        width: 100.w,
                        height: 100.w,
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
                            File(_imagePath!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                    else
                      Container(
                        width: 80.w,
                        height: 80.w,
                        decoration: BoxDecoration(
                          color: MainColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Icon(
                          isEditing ? Icons.edit : Icons.add_box,
                          size: 40.sp,
                          color: MainColors.primary,
                        ),
                      ),
                    SizedBox(height: 16.h),
                    Text(
                      isEditing ? 'تعديل معلومات القائمة' : 'إنشاء قائمة جديدة',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: MainColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      isEditing
                          ? 'قم بتحديث بيانات القائمة'
                          : 'أدخل اسم ووصف القائمة الجديدة',
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: MainColors.muted),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40.h),

              // List Name Field
              TextFormField(
                controller: _nameController,
                validator: (value) => value!.isEmpty ? 'يرجى إدخال اسم القائمة' : null,
                style: TextStyle(color: MainColors.onSurface),
                decoration: InputDecoration(
                  labelText: 'اسم القائمة',
                  hintText: 'أدخل اسم القائمة',
                  prefixIcon: Icon(
                    Icons.list_alt,
                    color: MainColors.primary,
                    size: 20.sp,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(color: MainColors.primary, width: 2),
                  ),
                  labelStyle: TextStyle(color: MainColors.muted),
                  filled: true,
                  fillColor: MainColors.surface,
                ),
              ),

              SizedBox(height: 20.h),

              // Description Field
              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                style: TextStyle(color: MainColors.onSurface),
                decoration: InputDecoration(
                  labelText: 'وصف القائمة (اختياري)',
                  hintText: 'أدخل وصفاً للقائمة لتسهيل التذكر',
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(bottom: 60.h),
                    child: Icon(
                      Icons.description,
                      color: MainColors.primary,
                      size: 20.sp,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(color: MainColors.primary, width: 2),
                  ),
                  labelStyle: TextStyle(color: MainColors.muted),
                  filled: true,
                  fillColor: MainColors.surface,
                ),
              ),

              SizedBox(height: 30.h),

              // Image Section
              Card(
                color: MainColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.image,
                            color: MainColors.primary,
                            size: 20.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'صورة القائمة',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: MainColors.onSurface,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      // Display Image if exists
                      if (_imagePath != null)
                        Column(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 200.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: MainColors.primary.withValues(alpha: 0.2),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.file(
                                  File(_imagePath!),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(height: 12.h),
                            TextButton.icon(
                              onPressed: () => setState(() => _imagePath = null),
                              icon: Icon(
                                Icons.delete,
                                color: MainColors.error,
                                size: 16.sp,
                              ),
                              label: Text(
                                'إزالة الصورة',
                                style: TextStyle(
                                  color: MainColors.error,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ],
                        ),

                      // Image Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () async {
                                final imagePath = await ImageService.pickImage();
                                if (imagePath != null) {
                                  setState(() => _imagePath = imagePath);
                                }
                              },
                              icon: Icon(
                                Icons.photo_library,
                                size: 18.sp,
                              ),
                              label: Text(
                                'اختيار صورة',
                                style: TextStyle(fontSize: 14.sp),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MainColors.warning,
                                foregroundColor: MainColors.background,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 12.h,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () async {
                                final imagePath = await ImageService.takePhoto();
                                if (imagePath != null) {
                                  setState(() => _imagePath = imagePath);
                                }
                              },
                              icon: Icon(
                                Icons.camera_alt,
                                size: 18.sp,
                              ),
                              label: Text(
                                'التقاط صورة',
                                style: TextStyle(fontSize: 14.sp),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MainColors.accent,
                                foregroundColor: MainColors.onPrimary,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 12.h,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20.h),

              // Audio Section
              Card(
                color: MainColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.audiotrack,
                            color: MainColors.primary,
                            size: 20.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'التسجيل الصوتي للقائمة',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: MainColors.onSurface,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      // Display Audio if exists
                      if (_audioPath != null)
                        Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: MainColors.primaryLight,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: MainColors.primary.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.audiotrack,
                                    color: MainColors.primary,
                                    size: 20.sp,
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    'تسجيل صوتي مرفق',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: MainColors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 12.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () => AudioService.playRecording(_audioPath!),
                                    icon: Icon(Icons.play_arrow, size: 16.sp),
                                    label: Text('تشغيل', style: TextStyle(fontSize: 12.sp)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: MainColors.primary,
                                      foregroundColor: MainColors.onPrimary,
                                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8.r),
                                      ),
                                    ),
                                  ),
                                  TextButton.icon(
                                    onPressed: () => setState(() => _audioPath = null),
                                    icon: Icon(
                                      Icons.delete,
                                      color: MainColors.error,
                                      size: 16.sp,
                                    ),
                                    label: Text(
                                      'إزالة التسجيل',
                                      style: TextStyle(
                                        color: MainColors.error,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                      // Record Button
                      SizedBox(
                        width: double.infinity,
                        height: 56.h,
                        child: ElevatedButton.icon(
                          onPressed: _isRecording ? _stopRecording : _startRecording,
                          icon: Icon(
                            _isRecording ? Icons.stop : Icons.mic,
                            size: 20.sp,
                          ),
                          label: Text(
                            _isRecording ? 'إيقاف التسجيل' : 'بدء التسجيل',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isRecording ? MainColors.error : MainColors.accent,
                            foregroundColor: MainColors.onPrimary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            elevation: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 40.h),

              // Save Button
              SizedBox(
                height: 56.h,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _saveList,
                  icon: _isLoading
                      ? SizedBox(
                    width: 20.w,
                    height: 20.w,
                    child: CircularProgressIndicator(
                      color: MainColors.onPrimary,
                      strokeWidth: 2.w,
                    ),
                  )
                      : Icon(
                    Icons.save,
                    color: MainColors.onPrimary,
                    size: 18.sp,
                  ),
                  label: Text(
                    'حفظ القائمة',
                    style: TextStyle(
                      color: MainColors.onPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MainColors.primary,
                    foregroundColor: MainColors.onPrimary,
                    disabledBackgroundColor: MainColors.muted,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    elevation: 2,
                  ),
                ),
              ),

              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  void _startRecording() async {
    final path = await AudioService.startRecording();
    if (path != null) {
      setState(() => _isRecording = true);
    }
  }

  void _stopRecording() async {
    final path = await AudioService.stopRecording();
    if (path != null) {
      setState(() {
        _isRecording = false;
        _audioPath = path;
      });
    }
  }

  void _saveList() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        final currentUser = StorageService.getCurrentUser();
        if (currentUser != null) {
          final newList = AppList(
            id: widget.list?.id ?? const Uuid().v4(),
            userId: currentUser,
            name: _nameController.text,
            description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
            imagePath: _imagePath,
            audioPath: _audioPath,
            createdAt: widget.list?.createdAt ?? DateTime.now(),
          );

          await StorageService.addList(newList);

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(widget.list == null ? 'تم إنشاء القائمة بنجاح' : 'تم تحديث القائمة بنجاح'),
                backgroundColor: MainColors.primary,
              ),
            );
            Navigator.pop(context);
          }
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('حدث خطأ: ${e.toString()}'),
              backgroundColor: MainColors.error,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }
}