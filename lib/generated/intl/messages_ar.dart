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

  static String m0(value) => "${value} سعرة";

  static String m1(count) => "منذ ${count} يوم";

  static String m2(grams, percent) => "${grams} جم (${percent}%)";

  static String m3(value) => "${value} جم";

  static String m4(author) => "الصورة بواسطة ${author}";

  static String m5(email) => "تم تسجيل الدخول باسم ${email}";

  static String m6(count) =>
      "${Intl.plural(count, zero: 'يجب أن يكون الطول أقل من صفر أحرف', one: 'يجب أن يكون الطول أقل من حرف واحد', two: 'يجب أن يكون الطول أقل من حرفين', few: 'يجب أن يكون الطول أقل من ${count} أحرف', many: 'يجب أن يكون الطول أقل من ${count} حرفًا', other: 'يجب أن يكون الطول أقل من ${count} حرف')}";

  static String m7(count) =>
      "${Intl.plural(count, zero: 'يجب ألا يقل الطول عن صفر أحرف', one: 'يجب أن يتكون من حرف واحد على الأقل', two: 'يجب أن يتكون من حرفين على الأقل', few: 'يجب أن يتكون من ${count} أحرف على الأقل', many: 'يجب أن يتكون من ${count} حرفًا على الأقل', other: 'يجب أن يتكون من ${count} حرف على الأقل')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accountSectionTitle": MessageLookupByLibrary.simpleMessage("الحساب"),
    "accountSignOut": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "accountSignOutConfirmationMessage": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من تسجيل الخروج من حسابك؟",
    ),
    "accountSignOutConfirmationTitle": MessageLookupByLibrary.simpleMessage(
      "تسجيل الخروج؟",
    ),
    "accountSignOutFailure": MessageLookupByLibrary.simpleMessage(
      "تعذر تسجيل الخروج. حاول مرة أخرى.",
    ),
    "accountSwitch": MessageLookupByLibrary.simpleMessage("تبديل الحساب"),
    "addMeal": MessageLookupByLibrary.simpleMessage("إضافة وجبة"),
    "addMealTitle": MessageLookupByLibrary.simpleMessage("إضافة وجبة"),
    "aiAdviceTitle": MessageLookupByLibrary.simpleMessage(
      "نصائح الذكاء الاصطناعي",
    ),
    "aiAnalysis": MessageLookupByLibrary.simpleMessage(
      "تحليل بالذكاء الاصطناعي",
    ),
    "aiAnalysisResultTitle": MessageLookupByLibrary.simpleMessage(
      "نتيجة التحليل الذكي",
    ),
    "aiChatInputHint": MessageLookupByLibrary.simpleMessage(
      "اسأل عن التغذية أو وجبتك...",
    ),
    "aiChatTitle": MessageLookupByLibrary.simpleMessage(
      "محادثة التغذية بالذكاء الاصطناعي",
    ),
    "aiChatTyping": MessageLookupByLibrary.simpleMessage(
      "الذكاء الاصطناعي يكتب الآن",
    ),
    "aiChatWelcome": MessageLookupByLibrary.simpleMessage(
      "اسألني عن التغذية أو عن وجبتك المحللة.",
    ),
    "allergyEggs": MessageLookupByLibrary.simpleMessage("البيض"),
    "allergyMilk": MessageLookupByLibrary.simpleMessage("الحليب"),
    "allergyOther": MessageLookupByLibrary.simpleMessage("أخرى"),
    "allergyPeanuts": MessageLookupByLibrary.simpleMessage("الفول السوداني"),
    "allergySafetyHint": MessageLookupByLibrary.simpleMessage(
      "تحقق دائمًا من ملصقات الطعام ومعلومات المكونات.",
    ),
    "allergySoy": MessageLookupByLibrary.simpleMessage("الصويا"),
    "allergyTreeNuts": MessageLookupByLibrary.simpleMessage("المكسرات الشجرية"),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "لديك حساب بالفعل؟",
    ),
    "alternativesLoadError": MessageLookupByLibrary.simpleMessage(
      "تعذر تحميل البدائل. حاول مرة أخرى.",
    ),
    "analyzeWithAi": MessageLookupByLibrary.simpleMessage(
      "تحليل بالذكاء الاصطناعي",
    ),
    "analyzingAlternative": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحليل هذا البديل...",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("NutriVision"),
    "appSettings": MessageLookupByLibrary.simpleMessage("إعدادات التطبيق"),
    "appSettingsAbout": MessageLookupByLibrary.simpleMessage("حول"),
    "appSettingsAppName": MessageLookupByLibrary.simpleMessage("اسم التطبيق"),
    "appSettingsPreferences": MessageLookupByLibrary.simpleMessage("التفضيلات"),
    "appSettingsTheme": MessageLookupByLibrary.simpleMessage("المظهر"),
    "appSettingsThemeDark": MessageLookupByLibrary.simpleMessage("داكن"),
    "appSettingsThemeLight": MessageLookupByLibrary.simpleMessage("فاتح"),
    "appSettingsThemeSystem": MessageLookupByLibrary.simpleMessage("النظام"),
    "appSettingsVersion": MessageLookupByLibrary.simpleMessage("الإصدار"),
    "askAiAboutMeal": MessageLookupByLibrary.simpleMessage(
      "اسأل الذكاء الاصطناعي عن هذه الوجبة",
    ),
    "backToLogin": MessageLookupByLibrary.simpleMessage(
      "العودة إلى تسجيل الدخول",
    ),
    "calorieGoal": MessageLookupByLibrary.simpleMessage("هدف السعرات الحرارية"),
    "calorieGoalInfo": MessageLookupByLibrary.simpleMessage(
      "هدف السعرات الحرارية دليل لمساعدتك. يمكنك تغييره في أي وقت من إعدادات ملفك الشخصي.",
    ),
    "calorieGoalLoadError": MessageLookupByLibrary.simpleMessage(
      "تعذر تحميل هدف السعرات الحرارية اليومي. حاول مرة أخرى.",
    ),
    "calorieGoalSaveError": MessageLookupByLibrary.simpleMessage(
      "تعذر حفظ هدفك اليومي. حاول مرة أخرى.",
    ),
    "calorieGoalSaved": MessageLookupByLibrary.simpleMessage(
      "تم حفظ هدف السعرات الحرارية اليومي.",
    ),
    "caloriesWithUnit": m0,
    "cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "carbs": MessageLookupByLibrary.simpleMessage("الكربوهيدرات"),
    "carbsLabel": MessageLookupByLibrary.simpleMessage("الكربوهيدرات"),
    "changePhoto": MessageLookupByLibrary.simpleMessage("تغيير الصورة"),
    "chartFridayShort": MessageLookupByLibrary.simpleMessage("الجمعة"),
    "chartMondayShort": MessageLookupByLibrary.simpleMessage("الإثنين"),
    "chartSaturdayShort": MessageLookupByLibrary.simpleMessage("السبت"),
    "chartSundayShort": MessageLookupByLibrary.simpleMessage("الأحد"),
    "chartThursdayShort": MessageLookupByLibrary.simpleMessage("الخميس"),
    "chartTuesdayShort": MessageLookupByLibrary.simpleMessage("الثلاثاء"),
    "chartWednesdayShort": MessageLookupByLibrary.simpleMessage("الأربعاء"),
    "chartWeekFive": MessageLookupByLibrary.simpleMessage("أسبوع 5"),
    "chartWeekFour": MessageLookupByLibrary.simpleMessage("أسبوع 4"),
    "chartWeekOne": MessageLookupByLibrary.simpleMessage("أسبوع 1"),
    "chartWeekThree": MessageLookupByLibrary.simpleMessage("أسبوع 3"),
    "chartWeekTwo": MessageLookupByLibrary.simpleMessage("أسبوع 2"),
    "chatHistoryLoadError": MessageLookupByLibrary.simpleMessage(
      "تعذر تحميل هذه المحادثة.",
    ),
    "chatHistoryLoading": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحميل المحادثة",
    ),
    "chooseAny": MessageLookupByLibrary.simpleMessage("اختر ما يناسبك"),
    "chooseFromGallery": MessageLookupByLibrary.simpleMessage(
      "الاختيار من المعرض",
    ),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "المتابعة باستخدام Google",
    ),
    "createAccount": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "dailyCalorieGoalSubtitle": MessageLookupByLibrary.simpleMessage(
      "اختر هدف السعرات الحرارية اليومي المناسب لك.",
    ),
    "dailyCalorieGoalTitle": MessageLookupByLibrary.simpleMessage(
      "حدد هدفك اليومي",
    ),
    "dailyCalorieTarget": MessageLookupByLibrary.simpleMessage(
      "هدف السعرات الحرارية اليومي",
    ),
    "daysAgo": m1,
    "defaultMealName": MessageLookupByLibrary.simpleMessage("وجبة محللة"),
    "describeMealHint": MessageLookupByLibrary.simpleMessage(
      "(مثال: دجاج مشوي مع أرز وخضروات)",
    ),
    "describeMealLabel": MessageLookupByLibrary.simpleMessage("صف وجبتك"),
    "detailedNutritionTitle": MessageLookupByLibrary.simpleMessage(
      "التغذية التفصيلية",
    ),
    "dietaryConflictHint": MessageLookupByLibrary.simpleMessage(
      "لا يمكن اختيار النباتي والنباتي الصرف معًا.",
    ),
    "dietaryIntroSubtitle": MessageLookupByLibrary.simpleMessage(
      "يساعدنا ذلك على تقديم وصفات وبدائل صحية تناسب احتياجاتك.",
    ),
    "dietaryIntroTitle": MessageLookupByLibrary.simpleMessage(
      "أخبرنا عن نظامك الغذائي",
    ),
    "dietaryPreferencesTitle": MessageLookupByLibrary.simpleMessage(
      "التفضيلات الغذائية",
    ),
    "dietarySetupContinue": MessageLookupByLibrary.simpleMessage("حفظ ومتابعة"),
    "dontHaveAccount": MessageLookupByLibrary.simpleMessage("ليس لديك حساب؟"),
    "editPreferences": MessageLookupByLibrary.simpleMessage(
      "تعديل التفضيلات الغذائية",
    ),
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
    "errorAiServiceUnavailable": MessageLookupByLibrary.simpleMessage(
      "خدمة الذكاء الاصطناعي مشغولة أو لم تستجب. يرجى المحاولة مرة أخرى بعد لحظات.",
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
    "errorMealDescriptionRequired": MessageLookupByLibrary.simpleMessage(
      "يرجى وصف وجبتك قبل التحليل.",
    ),
    "errorMealImageRequired": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار صورة للوجبة أو التقاطها أولًا.",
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
    "failedToLoadNutritionCharts": MessageLookupByLibrary.simpleMessage(
      "تعذر تحميل رسوم التغذية البيانية.",
    ),
    "fat": MessageLookupByLibrary.simpleMessage("الدهون"),
    "fatLabel": MessageLookupByLibrary.simpleMessage("الدهون"),
    "foodAllergies": MessageLookupByLibrary.simpleMessage("حساسية الطعام"),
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
    "glutenFreeDiet": MessageLookupByLibrary.simpleMessage("خالٍ من الغلوتين"),
    "goodAfternoon": MessageLookupByLibrary.simpleMessage("مساء الخير"),
    "goodEvening": MessageLookupByLibrary.simpleMessage("مساء الخير"),
    "goodMorning": MessageLookupByLibrary.simpleMessage("صباح الخير"),
    "gramsWithPercent": m2,
    "gramsWithUnit": m3,
    "healthGoals": MessageLookupByLibrary.simpleMessage("الأهداف الصحية"),
    "healthScoreTitle": MessageLookupByLibrary.simpleMessage("مؤشر الصحة"),
    "healthyAlternatives": MessageLookupByLibrary.simpleMessage("بدائل صحية"),
    "healthyAlternativesTitle": MessageLookupByLibrary.simpleMessage(
      "بدائل صحية",
    ),
    "helpSupport": MessageLookupByLibrary.simpleMessage("المساعدة والدعم"),
    "hidePassword": MessageLookupByLibrary.simpleMessage("إخفاء كلمة المرور"),
    "highProteinDiet": MessageLookupByLibrary.simpleMessage("غني بالبروتين"),
    "homeLoadError": MessageLookupByLibrary.simpleMessage("حدث خطأ ما."),
    "homeSubtitle": MessageLookupByLibrary.simpleMessage(
      "خطوات صغيرة تصنع تغييرًا كبيرًا.",
    ),
    "ingredientsTab": MessageLookupByLibrary.simpleMessage("مكونات"),
    "kcal": MessageLookupByLibrary.simpleMessage("سعرة"),
    "kcalPerDay": MessageLookupByLibrary.simpleMessage("سعرة حرارية / يوم"),
    "ketoDiet": MessageLookupByLibrary.simpleMessage("حمية الكيتو"),
    "lactoseFreeDiet": MessageLookupByLibrary.simpleMessage("خالٍ من اللاكتوز"),
    "languageArabic": MessageLookupByLibrary.simpleMessage("العربية"),
    "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "languageLabel": MessageLookupByLibrary.simpleMessage("اللغة"),
    "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "سجّل الدخول لمواصلة رحلتك نحو حياة صحية",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "lowSodiumDiet": MessageLookupByLibrary.simpleMessage("قليل الصوديوم"),
    "lowSugarDiet": MessageLookupByLibrary.simpleMessage("قليل السكر"),
    "macronutrients": MessageLookupByLibrary.simpleMessage(
      "العناصر الغذائية الكبرى",
    ),
    "mealAnalyzedSuccess": MessageLookupByLibrary.simpleMessage(
      "تم تحليل الوجبة بنجاح.",
    ),
    "mealDetailsTitle": MessageLookupByLibrary.simpleMessage("تفاصيل الوجبة"),
    "mealHistory": MessageLookupByLibrary.simpleMessage("سجل الوجبات"),
    "mealHistoryLoginRequired": MessageLookupByLibrary.simpleMessage(
      "يرجى تسجيل الدخول لعرض سجل وجباتك.",
    ),
    "mealInputImageTab": MessageLookupByLibrary.simpleMessage("صورة الوجبة"),
    "mealInputTextTab": MessageLookupByLibrary.simpleMessage("وصف الوجبة"),
    "mealPhotoPromptSubtitle": MessageLookupByLibrary.simpleMessage(
      "اختر صورة واضحة لوجبتك للحصول على تحليل غذائي دقيق بالذكاء الاصطناعي.",
    ),
    "mealPhotoPromptTitle": MessageLookupByLibrary.simpleMessage(
      "ارفع صورة للوجبة أو التقطها",
    ),
    "mealSaved": MessageLookupByLibrary.simpleMessage("تم حفظ الوجبة"),
    "mealSavedSuccess": MessageLookupByLibrary.simpleMessage(
      "تم حفظ الوجبة بنجاح.",
    ),
    "mealsTab": MessageLookupByLibrary.simpleMessage("وجبات"),
    "mindfulSwapTip": MessageLookupByLibrary.simpleMessage("نصيحة لبديل صحي"),
    "monthPeriod": MessageLookupByLibrary.simpleMessage("شهر"),
    "navCharts": MessageLookupByLibrary.simpleMessage("الرسوم البيانية"),
    "navChat": MessageLookupByLibrary.simpleMessage("محادثة الذكاء الاصطناعي"),
    "navHistory": MessageLookupByLibrary.simpleMessage("السجل"),
    "navHome": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "navProfile": MessageLookupByLibrary.simpleMessage("الملف الشخصي"),
    "next": MessageLookupByLibrary.simpleMessage("التالي"),
    "noAlternatives": MessageLookupByLibrary.simpleMessage(
      "لا توجد بدائل تطابق بحثك وتفضيلاتك.",
    ),
    "noAnalysisData": MessageLookupByLibrary.simpleMessage(
      "لا توجد بيانات تحليل متاحة.",
    ),
    "noMealDetails": MessageLookupByLibrary.simpleMessage(
      "لا توجد تفاصيل متاحة للوجبة.",
    ),
    "noMealsAdded": MessageLookupByLibrary.simpleMessage(
      "لا توجد وجبات مضافة بعد",
    ),
    "noMealsForThisDay": MessageLookupByLibrary.simpleMessage(
      "لا توجد وجبات في هذا اليوم",
    ),
    "notesHint": MessageLookupByLibrary.simpleMessage(
      "أضف ملاحظة (اختياري)...",
    ),
    "notesLabel": MessageLookupByLibrary.simpleMessage("ملاحظات"),
    "notificationMealReminders": MessageLookupByLibrary.simpleMessage(
      "تذكيرات الوجبات",
    ),
    "notificationMealRemindersSubtitle": MessageLookupByLibrary.simpleMessage(
      "احصل على تذكيرات في أوقات وجباتك المعتادة.",
    ),
    "notificationWaterReminders": MessageLookupByLibrary.simpleMessage(
      "تذكيرات شرب الماء",
    ),
    "notificationWaterRemindersSubtitle": MessageLookupByLibrary.simpleMessage(
      "حافظ على انتظام شرب الماء بتذكيرات دورية.",
    ),
    "notificationWeeklySummary": MessageLookupByLibrary.simpleMessage(
      "ملخص أسبوعي",
    ),
    "notificationWeeklySummarySubtitle": MessageLookupByLibrary.simpleMessage(
      "احصل على نظرة أسبوعية لتقدمك في التغذية.",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("الإشعارات"),
    "nutritionChartsTitle": MessageLookupByLibrary.simpleMessage(
      "رسوم التغذية البيانية",
    ),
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
    "otherAllergyHint": MessageLookupByLibrary.simpleMessage(
      "اكتب نوع الحساسية",
    ),
    "otherAllergyRequired": MessageLookupByLibrary.simpleMessage(
      "اكتب نوع الحساسية الأخرى للمتابعة.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "passwordHint": MessageLookupByLibrary.simpleMessage("أدخل كلمة المرور"),
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "المعلومات الشخصية",
    ),
    "photoCredit": m4,
    "preferencesSaveError": MessageLookupByLibrary.simpleMessage(
      "تعذر حفظ التفضيلات. حاول مرة أخرى.",
    ),
    "preferencesSaved": MessageLookupByLibrary.simpleMessage(
      "تم حفظ التفضيلات.",
    ),
    "profileLoadError": MessageLookupByLibrary.simpleMessage(
      "تعذر تحميل الملف الشخصي. حاول مرة أخرى.",
    ),
    "profileSaveError": MessageLookupByLibrary.simpleMessage(
      "تعذر حفظ الملف الشخصي. حاول مرة أخرى.",
    ),
    "profileSettingsTitle": MessageLookupByLibrary.simpleMessage(
      "الملف الشخصي والإعدادات",
    ),
    "protein": MessageLookupByLibrary.simpleMessage("البروتين"),
    "proteinLabel": MessageLookupByLibrary.simpleMessage("البروتين"),
    "quickActions": MessageLookupByLibrary.simpleMessage("إجراءات سريعة"),
    "quickSelect": MessageLookupByLibrary.simpleMessage("اختيارات سريعة"),
    "recentMeals": MessageLookupByLibrary.simpleMessage("الوجبات الأخيرة"),
    "removePhoto": MessageLookupByLibrary.simpleMessage("إزالة الصورة"),
    "resendVerificationLink": MessageLookupByLibrary.simpleMessage(
      "إعادة إرسال رابط التحقق",
    ),
    "resetLinkSent": MessageLookupByLibrary.simpleMessage(
      "إذا كان هذا البريد مسجلًا، فسيتم إرسال رابط إعادة التعيين.",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
    "saveAndContinue": MessageLookupByLibrary.simpleMessage("حفظ ومتابعة"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("حفظ التغييرات"),
    "saveMeal": MessageLookupByLibrary.simpleMessage("حفظ الوجبة"),
    "savePreferences": MessageLookupByLibrary.simpleMessage("حفظ التفضيلات"),
    "scanImage": MessageLookupByLibrary.simpleMessage("اختيار صورة"),
    "searchHint": MessageLookupByLibrary.simpleMessage(
      "ابحث عن وجبات أو وصفات أو عناصر غذائية...",
    ),
    "searchIngredientHint": MessageLookupByLibrary.simpleMessage(
      "ابحث عن مكوّن...",
    ),
    "searchMealHint": MessageLookupByLibrary.simpleMessage("ابحث عن وجبة..."),
    "searchSnackHint": MessageLookupByLibrary.simpleMessage(
      "ابحث عن وجبة خفيفة...",
    ),
    "selectImageSource": MessageLookupByLibrary.simpleMessage(
      "اختر مصدر الصورة",
    ),
    "sendMessage": MessageLookupByLibrary.simpleMessage("إرسال"),
    "sendResetLink": MessageLookupByLibrary.simpleMessage(
      "إرسال رابط إعادة التعيين",
    ),
    "setupStepOneOfTwo": MessageLookupByLibrary.simpleMessage("الخطوة 1 من 2"),
    "setupStepTwoOfTwo": MessageLookupByLibrary.simpleMessage("الخطوة 2 من 2"),
    "showPassword": MessageLookupByLibrary.simpleMessage("إظهار كلمة المرور"),
    "signUp": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "signedInAs": m5,
    "signedInSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم تسجيل الدخول بنجاح.",
    ),
    "signupSubtitle": MessageLookupByLibrary.simpleMessage(
      "ابدأ رحلتك نحو حياة أكثر صحة",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("تخطي"),
    "skipForNow": MessageLookupByLibrary.simpleMessage("تخطي الآن"),
    "snacksTab": MessageLookupByLibrary.simpleMessage("وجبات خفيفة"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. حاول مرة أخرى.",
    ),
    "splashTagline": MessageLookupByLibrary.simpleMessage(
      "غذاء أفضل\nحياة أكثر إشراقًا",
    ),
    "takePhoto": MessageLookupByLibrary.simpleMessage("التقاط صورة"),
    "testScreenTitle": MessageLookupByLibrary.simpleMessage("شاشة الاختبار"),
    "today": MessageLookupByLibrary.simpleMessage("اليوم"),
    "todaysCalories": MessageLookupByLibrary.simpleMessage("سعرات اليوم"),
    "totalCalories": MessageLookupByLibrary.simpleMessage("إجمالي السعرات"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("حاول مرة أخرى"),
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
    "validationMaxLength": m6,
    "validationMinLength": m7,
    "validationNumber": MessageLookupByLibrary.simpleMessage(
      "يجب أن تحتوي كلمة المرور على رقم واحد على الأقل",
    ),
    "validationRequired": MessageLookupByLibrary.simpleMessage(
      "هذا الحقل مطلوب",
    ),
    "validationValidName": MessageLookupByLibrary.simpleMessage(
      "أدخل اسمًا صالحًا",
    ),
    "veganDiet": MessageLookupByLibrary.simpleMessage("نباتي صرف"),
    "vegetarianDiet": MessageLookupByLibrary.simpleMessage("نباتي"),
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
    "viewFullImage": MessageLookupByLibrary.simpleMessage("عرض الصورة كاملة"),
    "weekPeriod": MessageLookupByLibrary.simpleMessage("أسبوع"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("مرحبًا بعودتك"),
    "yourEmailVerified": MessageLookupByLibrary.simpleMessage(
      "تم التحقق من بريدك الإلكتروني.",
    ),
  };
}
