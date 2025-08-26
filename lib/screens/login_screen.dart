import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uuid/uuid.dart';
import '../services/storage_service.dart';
import '../models/user_model.dart';
import '../theme/colors.dart';
import 'home_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _usernameController = TextEditingController();
  bool _isLogin = true;
  bool _isLoading = false;
  bool _passwordVisible = false;

  void _navigateToSignup() {
    setState(() {
      _isLogin = false;
    });
  }

  void _navigateToLogin() {
    setState(() {
      _isLogin = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.background,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 60.h),

                  // App Icon
                  Container(
                    width: 120.w,
                    height: 120.w,
                    decoration: BoxDecoration(
                      color: MainColors.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: MainColors.primary.withValues(alpha: 0.3),
                          blurRadius: 20.r,
                          offset: Offset(0, 10.h),
                        ),
                      ],
                    ),
                    child: Icon(
                      _isLogin ? Icons.child_care : Icons.person_add,
                      size: 60.sp,
                      color: MainColors.onPrimary,
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // App Title
                  Text(
                    'تطبيق البطاقات التعليمية',
                    style: Theme.of(context).textTheme.displayMedium
                        ?.copyWith(
                      color: MainColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 8.h),

                  // Subtitle
                  Text(
                    _isLogin ? 'سجل دخولك للمتابعة' : 'أدخل بياناتك لإنشاء حساب جديد',
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: MainColors.muted),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 48.h),

                  // Username Field (only for signup)
                  if (!_isLogin)
                    Column(
                      children: [
                        TextFormField(
                          controller: _usernameController,
                          validator: (value) => value!.isEmpty ? 'يرجى إدخال اسم المستخدم' : null,
                          style: TextStyle(color: MainColors.onSurface),
                          decoration: InputDecoration(
                            labelText: 'اسم المستخدم',
                            hintText: 'أدخل اسم المستخدم',
                            prefixIcon: Icon(
                              Icons.person,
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
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    ),

                  // Email/Phone Field
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textDirection: TextDirection.ltr,
                    validator: (value) => value!.isEmpty ? 'يرجى إدخال البريد الإلكتروني' : null,
                    style: TextStyle(color: MainColors.onSurface),
                    decoration: InputDecoration(
                      labelText: 'البريد الإلكتروني',
                      hintText: 'example@email.com',
                      prefixIcon: Icon(
                        Icons.email,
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
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Password Field
                  TextFormField(
                    controller: _passwordController,
                    obscureText: !_passwordVisible,
                    validator: (value) => value!.isEmpty ? 'يرجى إدخال كلمة المرور' : null,
                    style: TextStyle(color: MainColors.onSurface),
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور',
                      hintText: 'أدخل كلمة المرور',
                      prefixIcon: Icon(
                        Icons.lock,
                        color: MainColors.primary,
                        size: 20.sp,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _passwordVisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: MainColors.primary,
                          size: 20.sp,
                        ),
                        onPressed: () {
                          setState(() {
                            _passwordVisible = !_passwordVisible;
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(color: MainColors.primary, width: 2),
                      ),
                      labelStyle: TextStyle(color: MainColors.muted),
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Login/Signup Button
                  SizedBox(
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MainColors.primary,
                        foregroundColor: MainColors.onPrimary,
                        disabledBackgroundColor: MainColors.muted,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        elevation: 2,
                      ),
                      child: _isLoading
                          ? SizedBox(
                        width: 24.w,
                        height: 24.w,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.w,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            MainColors.onPrimary,
                          ),
                        ),
                      )
                          : Text(
                        _isLogin ? 'تسجيل الدخول' : 'إنشاء حساب',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: MainColors.onPrimary,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Forgot Password Link (only for login)
                  if (_isLogin)
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text(
                              'ميزة نسيت كلمة المرور غير متوفرة حالياً',
                            ),
                            backgroundColor: MainColors.secondary,
                          ),
                        );
                      },
                      child: Text(
                        'نسيت كلمة المرور؟',
                        style: TextStyle(
                          color: MainColors.primary,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),

                  SizedBox(height: 32.h),

                  // Divider
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: MainColors.outline,
                          thickness: 1.h,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          'أو',
                          style: TextStyle(
                            color: MainColors.muted,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: MainColors.outline,
                          thickness: 1.h,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 16.h),

                  // Toggle between Login/Signup
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _isLogin ? 'ليس لديك حساب؟ ' : 'لديك حساب بالفعل؟ ',
                        style: TextStyle(
                          color: MainColors.muted,
                          fontSize: 14.sp,
                        ),
                      ),
                      TextButton(
                        onPressed: _isLogin ? _navigateToSignup : _navigateToLogin,
                        child: Text(
                          _isLogin ? 'إنشاء حساب جديد' : 'تسجيل دخول',
                          style: TextStyle(
                            color: MainColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        if (_isLogin) {
          // تسجيل الدخول
          final user = StorageService.getUserByEmail(_emailController.text);
          if (user != null && user.password == _passwordController.text) {
            await StorageService.setCurrentUser(user.id);
            if (mounted) {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen())
              );
            }
          } else {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('البريد الإلكتروني أو كلمة المرور غير صحيحة'),
                  backgroundColor: MainColors.error,
                ),
              );
            }
          }
        } else {
          // إنشاء حساب
          final uuid = const Uuid().v4();
          final newUser = User(
            id: uuid,
            username: _usernameController.text,
            email: _emailController.text,
            password: _passwordController.text,
          );

          await StorageService.addUser(newUser);
          await StorageService.setCurrentUser(uuid);
          if (mounted) {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen())
            );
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