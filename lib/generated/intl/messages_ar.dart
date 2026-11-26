// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ar';

  static String m0(email) => "تم تسجيل الدخول باسم ${email}";

  static String m1(count) =>
      "${Intl.plural(count, zero: 'يجب أن يكون الطول أقل من صفر أحرف', one: 'يجب أن يكون الطول أقل من حرف واحد', two: 'يجب أن يكون الطول أقل من حرفين', few: 'يجب أن يكون الطول أقل من ${count} أحرف', many: 'يجب أن يكون الطول أقل من ${count} حرفًا', other: 'يجب أن يكون الطول أقل من ${count} حرف')}";

  static String m2(count) =>
      "${Intl.plural(count, zero: 'يجب ألا يقل الطول عن صفر أحرف', one: 'يجب أن يتكون من حرف واحد على الأقل', two: 'يجب أن يتكون من حرفين على الأقل', few: 'يجب أن يتكون من ${count} أحرف على الأقل', many: 'يجب أن يتكون من ${count} حرفًا على الأقل', other: 'يجب أن يتكون من ${count} حرف على الأقل')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "addMeal": MessageLookupByLibrary.simpleMessage("إضافة وجبة"),
    "aiAnalysis": MessageLookupByLibrary.simpleMessage(
      "تحليل بالذكاء الاصطناعي",
    ),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "لديك حساب بالفعل؟",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("NutriVision"),
    "backToLogin": MessageLookupByLibrary.simpleMessage(
      "العودة إلى تسجيل الدخول",
    ),
    "carbs": MessageLookupByLibrary.simpleMessage("الكربوهيدرات"),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "المتابعة باستخدام Google",
    ),
    "createAccount": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "dontHaveAccount": MessageLookupByLibrary.simpleMessage("ليس لديك حساب؟"),
    "emailAddress": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "emailHint": MessageLookupByLibrary.simpleMessage("you@example.com"),
    "emailNotVerifiedYet": MessageLookupByLibrary.simpleMessage(
      "لم يتم التحقق من بريدك الإلكتروني بعد. تحقق من صندوق الوارد وحاول مرة أخرى.",
    ),
    "emailUnavailable": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني غير متاح",
    ),
    "emailVerified": MessageLookupByLibrary.simpleMessage(
      "تم التحقق من البريد الإلكتروني",
    ),
    "errorAccountDisabled": MessageLookupByLibrary.simpleMessage(
      "تم تعطيل هذا الحساب.",
    ),
    "errorAccountExistsWithDifferentCredential":
        MessageLookupByLibrary.simpleMessage(
          "يوجد حساب مسجل بطريقة تسجيل دخول أخرى.",
        ),
    "errorAuthenticationFailed": MessageLookupByLibrary.simpleMessage(
      "تعذر تسجيل الدخول. حاول مرة أخرى.",
    ),
    "errorCancelled": MessageLookupByLibrary.simpleMessage("تم الإلغاء."),
    "errorCredentialAlreadyInUse": MessageLookupByLibrary.simpleMessage(
      "بيانات تسجيل الدخول هذه مرتبطة بحساب آخر بالفعل.",
    ),
    "errorEmailAlreadyInUse": MessageLookupByLibrary.simpleMessage(
      "يوجد حساب مسجل بهذا البريد الإلكتروني بالفعل.",
    ),
    "errorEmailNotVerified": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من بريدك الإلكتروني قبل المتابعة.",
    ),
    "errorExpiredActionCode": MessageLookupByLibrary.simpleMessage(
      "انتهت صلاحية رابط التحقق.",
    ),
    "errorForbidden": MessageLookupByLibrary.simpleMessage(
      "ليست لديك صلاحية لتنفيذ هذا الإجراء.",
    ),
    "errorInvalidCredentials": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني أو كلمة المرور غير صحيحة.",
    ),
    "errorInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "أدخل بريدًا إلكترونيًا صالحًا.",
    ),
    "errorInvalidInput": MessageLookupByLibrary.simpleMessage(
      "يرجى مراجعة البيانات المدخلة.",
    ),
    "errorInvalidResponse": MessageLookupByLibrary.simpleMessage(
      "استجابة غير متوقعة من الخادم.",
    ),
    "errorInvalidVerificationCode": MessageLookupByLibrary.simpleMessage(
      "رمز التحقق غير صالح.",
    ),
    "errorNetwork": MessageLookupByLibrary.simpleMessage(
      "لا يوجد اتصال بالإنترنت. حاول مرة أخرى.",
    ),
    "errorNotConfigured": MessageLookupByLibrary.simpleMessage(
      "طريقة تسجيل الدخول هذه غير متاحة حاليًا.",
    ),
    "errorNotFound": MessageLookupByLibrary.simpleMessage(
      "لم نتمكن من العثور على ما تبحث عنه.",
    ),
    "errorPayloadTooLarge": MessageLookupByLibrary.simpleMessage(
      "حجم الملف كبير جدًا.",
    ),
    "errorRateLimited": MessageLookupByLibrary.simpleMessage(
      "محاولات كثيرة. انتظر قليلًا ثم حاول مرة أخرى.",
    ),
    "errorRequiresRecentLogin": MessageLookupByLibrary.simpleMessage(
      "سجّل الدخول مرة أخرى لإكمال هذا الإجراء.",
    ),
    "errorServer": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ في الخادم. حاول مرة أخرى لاحقًا.",
    ),
    "errorTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الطلب. حاول مرة أخرى.",
    ),
    "errorUnauthorized": MessageLookupByLibrary.simpleMessage(
      "انتهت صلاحية جلستك. سجّل الدخول مرة أخرى.",
    ),
    "errorUnknown": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. حاول مرة أخرى.",
    ),
    "errorValidation": MessageLookupByLibrary.simpleMessage(
      "يرجى مراجعة البيانات المدخلة.",
    ),
    "errorWeakPassword": MessageLookupByLibrary.simpleMessage(
      "اختر كلمة مرور أقوى.",
    ),
    "fat": MessageLookupByLibrary.simpleMessage("الدهون"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage(
      "هل نسيت كلمة المرور؟",
    ),
    "forgotPasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "أدخل البريد الإلكتروني المرتبط بحسابك، وسنرسل إليك رابطًا لإعادة تعيين كلمة المرور.",
    ),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور؟",
    ),
    "fullName": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
    "fullNameHint": MessageLookupByLibrary.simpleMessage("أدخل اسمك"),
    "getStarted": MessageLookupByLibrary.simpleMessage("ابدأ الآن"),
    "goodMorning": MessageLookupByLibrary.simpleMessage("صباح الخير"),
    "healthyAlternatives": MessageLookupByLibrary.simpleMessage("بدائل صحية"),
    "hidePassword": MessageLookupByLibrary.simpleMessage("إخفاء كلمة المرور"),
    "homeSubtitle": MessageLookupByLibrary.simpleMessage(
      "خطوات صغيرة تصنع تغييرًا كبيرًا.",
    ),
    "kcal": MessageLookupByLibrary.simpleMessage("سعرة"),
    "languageArabic": MessageLookupByLibrary.simpleMessage("العربية"),
    "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "languageLabel": MessageLookupByLibrary.simpleMessage("اللغة"),
    "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "سجّل الدخول لمواصلة رحلتك نحو حياة صحية",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "navCharts": MessageLookupByLibrary.simpleMessage("الرسوم البيانية"),
    "navHistory": MessageLookupByLibrary.simpleMessage("السجل"),
    "navHome": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "navProfile": MessageLookupByLibrary.simpleMessage("الملف الشخصي"),
    "next": MessageLookupByLibrary.simpleMessage("التالي"),
    "onboardingOneDescription": MessageLookupByLibrary.simpleMessage(
      "صِف وجبتك ببساطة لتحصل على تحليل فوري واقتراحات لبدائل صحية.",
    ),
    "onboardingOneTitle": MessageLookupByLibrary.simpleMessage(
      "رؤى غذائية\nمدعومة بالذكاء الاصطناعي",
    ),
    "onboardingThreeDescription": MessageLookupByLibrary.simpleMessage(
      "تابع تغذيتك واتخذ خيارات بسيطة تدعم أهدافك.",
    ),
    "onboardingThreeTitle": MessageLookupByLibrary.simpleMessage(
      "ابنِ عادات صحية",
    ),
    "onboardingTwoDescription": MessageLookupByLibrary.simpleMessage(
      "اكتشف وصفات جديدة وبدائل صحية، وابنِ عادات أفضل.",
    ),
    "onboardingTwoTitle": MessageLookupByLibrary.simpleMessage(
      "خيارات صحية\nبكل سهولة",
    ),
    "or": MessageLookupByLibrary.simpleMessage("أو"),
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "passwordHint": MessageLookupByLibrary.simpleMessage("أدخل كلمة المرور"),
    "protein": MessageLookupByLibrary.simpleMessage("البروتين"),
    "quickActions": MessageLookupByLibrary.simpleMessage("إجراءات سريعة"),
    "recentMeals": MessageLookupByLibrary.simpleMessage("الوجبات الأخيرة"),
    "resendVerificationLink": MessageLookupByLibrary.simpleMessage(
      "إعادة إرسال رابط التحقق",
    ),
    "resetLinkSent": MessageLookupByLibrary.simpleMessage(
      "إذا كان هذا البريد مسجلًا، فسيتم إرسال رابط إعادة التعيين.",
    ),
    "searchHint": MessageLookupByLibrary.simpleMessage(
      "ابحث عن وجبات أو وصفات أو عناصر غذائية...",
    ),
    "sendResetLink": MessageLookupByLibrary.simpleMessage(
      "إرسال رابط إعادة التعيين",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("إظهار كلمة المرور"),
    "signUp": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "signedInAs": m0,
    "signedInSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم تسجيل الدخول بنجاح.",
    ),
    "signupSubtitle": MessageLookupByLibrary.simpleMessage(
      "ابدأ رحلتك نحو حياة أكثر صحة",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("تخطي"),
    "splashTagline": MessageLookupByLibrary.simpleMessage(
      "غذاء أفضل\nحياة أكثر إشراقًا",
    ),
    "testScreenTitle": MessageLookupByLibrary.simpleMessage("شاشة الاختبار"),
    "todaysCalories": MessageLookupByLibrary.simpleMessage("سعرات اليوم"),
    "unknownUser": MessageLookupByLibrary.simpleMessage("مستخدم"),
    "useAnotherAccount": MessageLookupByLibrary.simpleMessage(
      "استخدام حساب آخر",
    ),
    "validationCapitalLetter": MessageLookupByLibrary.simpleMessage(
      "يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل",
    ),
    "validationInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني غير صالح",
    ),
    "validationMaxLength": m1,
    "validationMinLength": m2,
    "validationNumber": MessageLookupByLibrary.simpleMessage(
      "يجب أن تحتوي كلمة المرور على رقم واحد على الأقل",
    ),
    "validationRequired": MessageLookupByLibrary.simpleMessage(
      "هذا الحقل مطلوب",
    ),
    "validationValidName": MessageLookupByLibrary.simpleMessage(
      "أدخل اسمًا صالحًا",
    ),
    "verificationEmailSent": MessageLookupByLibrary.simpleMessage(
      "تم إرسال رسالة التحقق.",
    ),
    "verifiedEmailAction": MessageLookupByLibrary.simpleMessage(
      "لقد تحققت من بريدي الإلكتروني",
    ),
    "verifyEmailSubtitle": MessageLookupByLibrary.simpleMessage(
      "أرسلنا رابط التحقق إلى:",
    ),
    "verifyEmailTitle": MessageLookupByLibrary.simpleMessage(
      "تحقق من بريدك الإلكتروني",
    ),
    "viewAll": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("مرحبًا بعودتك"),
    "yourEmailVerified": MessageLookupByLibrary.simpleMessage(
      "تم التحقق من بريدك الإلكتروني.",
    ),
  };
}
