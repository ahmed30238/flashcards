class ArabicText {
  // App
  static const String appTitle = 'بطاقات التعبير';

  // Auth
  static const String login = 'تسجيل الدخول';
  static const String createAccount = 'إنشاء حساب جديد';
  static const String phoneNumber = 'رقم الهاتف';
  static const String password = 'كلمة المرور';
  static const String confirmPassword = 'تأكيد كلمة المرور';
  static const String phoneRequired = 'رقم الهاتف مطلوب';
  static const String passwordRequired = 'كلمة المرور مطلوبة';
  static const String confirmPasswordRequired = 'تأكيد كلمة المرور مطلوب';
  static const String passwordTooShort = 'كلمة المرور قصيرة جداً';
  static const String passwordMismatch = 'كلمة المرور غير متطابقة';
  static const String loginFailed = 'فشل تسجيل الدخول';
  static const String signupFailed = 'فشل إنشاء الحساب';

  // Child Profile
  static const String childProfile = 'ملف الطفل';
  static const String addChildProfile = 'إضافة ملف الطفل';
  static const String childName = 'اسم الطفل';
  static const String childNameRequired = 'اسم الطفل مطلوب';
  static const String recordChildName = 'سجل اسم الطفل';
  static const String recordAudioRequired = 'تسجيل الصوت مطلوب';
  static const String saveAndContinue = 'حفظ والمتابعة';
  static const String children = 'الأطفال';
  static const String addChild = 'إضافة طفل';
  static const String childAdded = 'تم إضافة الطفل بنجاح';

  // Flashcards
  static const String noFlashcards = 'لا توجد بطاقات';
  static const String addFlashcard = 'إضافة بطاقة';
  static const String sentence = 'الجملة';
  static const String selectImage = 'اختر صورة';
  static const String recordSentence = 'سجل الجملة';
  static const String flashcardAdded = 'تم إضافة البطاقة بنجاح';

  // Audio
  static const String startRecording = 'بدء التسجيل';
  static const String stopRecording = 'إيقاف التسجي';

  static String recordingInProgress = "";

  static var playing = "";

  static var playRecording = "";

  static String recordingComplete = "";

  static String saveFailed = "";

  static String fillAllFields = "fillAllFields";

  static String settings = "";
}
// isEmpty)
  
//    {
//                       return ArabicText.phoneRequired;
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 16),
//                 TextFormField(
//                   controller: _passwordController,
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     labelText: ArabicText.password,
//                     prefixIcon: Icon(Icons.lock),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return ArabicText.passwordRequired;
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 24),
//                 ElevatedButton(
//                   onPressed: _isLoading ? null : _login,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue.shade600,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: _isLoading
//                       ? CircularProgressIndicator(color: Colors.white)
//                       : Text(ArabicText.login),
//                 ),
//                 SizedBox(height: 16),
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).push(
//                       MaterialPageRoute(builder: (_) => SignupScreen()),
//                     );
//                   },
//                   child: Text(ArabicText.createAccount),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }