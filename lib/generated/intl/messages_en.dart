// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(value) => "${value} kcal";

  static String m1(count) => "${count}d";

  static String m2(grams, percent) => "${grams}g (${percent}%)";

  static String m3(value) => "${value}g";

  static String m4(author) => "Photo by ${author}";

  static String m5(email) => "Signed in as ${email}";

  static String m6(count) =>
      "${Intl.plural(count, one: 'Must be less than one character', other: 'Must be less than ${count} characters')}";

  static String m7(count) =>
      "${Intl.plural(count, one: 'Must be at least one character', other: 'Must be at least ${count} characters')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accountSectionTitle": MessageLookupByLibrary.simpleMessage("Account"),
    "accountSignOut": MessageLookupByLibrary.simpleMessage("Sign out"),
    "accountSignOutConfirmationMessage": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to sign out of your account?",
    ),
    "accountSignOutConfirmationTitle": MessageLookupByLibrary.simpleMessage(
      "Sign out?",
    ),
    "accountSignOutFailure": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t sign out. Please try again.",
    ),
    "accountSwitch": MessageLookupByLibrary.simpleMessage("Switch account"),
    "addMeal": MessageLookupByLibrary.simpleMessage("Add Meal"),
    "addMealTitle": MessageLookupByLibrary.simpleMessage("Add Meal"),
    "aiAdviceTitle": MessageLookupByLibrary.simpleMessage("AI Advice"),
    "aiAnalysis": MessageLookupByLibrary.simpleMessage("AI Analysis"),
    "aiAnalysisResultTitle": MessageLookupByLibrary.simpleMessage(
      "AI Analysis Result",
    ),
    "aiChatInputHint": MessageLookupByLibrary.simpleMessage(
      "Ask about nutrition or your meal...",
    ),
    "aiChatTitle": MessageLookupByLibrary.simpleMessage("AI Nutrition Chat"),
    "aiChatTyping": MessageLookupByLibrary.simpleMessage("AI is typing"),
    "aiChatWelcome": MessageLookupByLibrary.simpleMessage(
      "Ask a nutrition question or ask about your analyzed meal.",
    ),
    "allergyEggs": MessageLookupByLibrary.simpleMessage("Eggs"),
    "allergyMilk": MessageLookupByLibrary.simpleMessage("Milk"),
    "allergyOther": MessageLookupByLibrary.simpleMessage("Other"),
    "allergyPeanuts": MessageLookupByLibrary.simpleMessage("Peanuts"),
    "allergySafetyHint": MessageLookupByLibrary.simpleMessage(
      "Always verify food labels and ingredient information.",
    ),
    "allergySoy": MessageLookupByLibrary.simpleMessage("Soy"),
    "allergyTreeNuts": MessageLookupByLibrary.simpleMessage("Tree Nuts"),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account?",
    ),
    "alternativesLoadError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load alternatives. Please try again.",
    ),
    "analyzeWithAi": MessageLookupByLibrary.simpleMessage("Analyze with AI"),
    "analyzingAlternative": MessageLookupByLibrary.simpleMessage(
      "Analyzing this alternative...",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("NutriVision"),
    "appSettings": MessageLookupByLibrary.simpleMessage("App Settings"),
    "appSettingsAbout": MessageLookupByLibrary.simpleMessage("About"),
    "appSettingsAppName": MessageLookupByLibrary.simpleMessage("App name"),
    "appSettingsPreferences": MessageLookupByLibrary.simpleMessage(
      "Preferences",
    ),
    "appSettingsTheme": MessageLookupByLibrary.simpleMessage("Theme"),
    "appSettingsThemeDark": MessageLookupByLibrary.simpleMessage("Dark"),
    "appSettingsThemeLight": MessageLookupByLibrary.simpleMessage("Light"),
    "appSettingsThemeSystem": MessageLookupByLibrary.simpleMessage("System"),
    "appSettingsVersion": MessageLookupByLibrary.simpleMessage("Version"),
    "askAiAboutMeal": MessageLookupByLibrary.simpleMessage(
      "Ask AI about this meal",
    ),
    "backToLogin": MessageLookupByLibrary.simpleMessage("Back to log in"),
    "calorieGoal": MessageLookupByLibrary.simpleMessage("Calorie Goal"),
    "calorieGoalInfo": MessageLookupByLibrary.simpleMessage(
      "Your calorie goal is a helpful guide. You can change it anytime in your profile settings.",
    ),
    "calorieGoalLoadError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load your daily calorie goal. Please try again.",
    ),
    "calorieGoalSaveError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t save your daily goal. Please try again.",
    ),
    "calorieGoalSaved": MessageLookupByLibrary.simpleMessage(
      "Daily calorie goal saved.",
    ),
    "caloriesWithUnit": m0,
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "carbs": MessageLookupByLibrary.simpleMessage("Carbs"),
    "carbsLabel": MessageLookupByLibrary.simpleMessage("Carbs"),
    "changePhoto": MessageLookupByLibrary.simpleMessage("Change Photo"),
    "chartFridayShort": MessageLookupByLibrary.simpleMessage("Fri"),
    "chartMondayShort": MessageLookupByLibrary.simpleMessage("Mon"),
    "chartSaturdayShort": MessageLookupByLibrary.simpleMessage("Sat"),
    "chartSundayShort": MessageLookupByLibrary.simpleMessage("Sun"),
    "chartThursdayShort": MessageLookupByLibrary.simpleMessage("Thu"),
    "chartTuesdayShort": MessageLookupByLibrary.simpleMessage("Tue"),
    "chartWednesdayShort": MessageLookupByLibrary.simpleMessage("Wed"),
    "chartWeekFive": MessageLookupByLibrary.simpleMessage("W5"),
    "chartWeekFour": MessageLookupByLibrary.simpleMessage("W4"),
    "chartWeekOne": MessageLookupByLibrary.simpleMessage("W1"),
    "chartWeekThree": MessageLookupByLibrary.simpleMessage("W3"),
    "chartWeekTwo": MessageLookupByLibrary.simpleMessage("W2"),
    "chatHistoryLoadError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load this conversation.",
    ),
    "chatHistoryLoading": MessageLookupByLibrary.simpleMessage(
      "Loading conversation",
    ),
    "chooseAny": MessageLookupByLibrary.simpleMessage("Choose any"),
    "chooseFromGallery": MessageLookupByLibrary.simpleMessage(
      "Choose from Gallery",
    ),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "createAccount": MessageLookupByLibrary.simpleMessage("Create Account"),
    "dailyCalorieGoalSubtitle": MessageLookupByLibrary.simpleMessage(
      "Choose a daily calorie target that works for you.",
    ),
    "dailyCalorieGoalTitle": MessageLookupByLibrary.simpleMessage(
      "Set Your Daily Goal",
    ),
    "dailyCalorieTarget": MessageLookupByLibrary.simpleMessage(
      "Daily Calorie Target",
    ),
    "daysAgo": m1,
    "defaultMealName": MessageLookupByLibrary.simpleMessage("Analyzed Meal"),
    "describeMealHint": MessageLookupByLibrary.simpleMessage(
      "(e.g. grilled chicken with rice and vegetables)",
    ),
    "describeMealLabel": MessageLookupByLibrary.simpleMessage(
      "Describe your meal",
    ),
    "detailedNutritionTitle": MessageLookupByLibrary.simpleMessage(
      "Detailed Nutrition",
    ),
    "dietaryConflictHint": MessageLookupByLibrary.simpleMessage(
      "Vegetarian and Vegan can\'t be selected together.",
    ),
    "dietaryIntroSubtitle": MessageLookupByLibrary.simpleMessage(
      "This helps us provide better recipes and healthy alternatives based on your needs.",
    ),
    "dietaryIntroTitle": MessageLookupByLibrary.simpleMessage(
      "Tell us about your diet",
    ),
    "dietaryPreferencesTitle": MessageLookupByLibrary.simpleMessage(
      "Dietary Preferences",
    ),
    "dietarySetupContinue": MessageLookupByLibrary.simpleMessage(
      "Save & Continue",
    ),
    "dontHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account?",
    ),
    "editPreferences": MessageLookupByLibrary.simpleMessage(
      "Edit dietary preferences",
    ),
    "emailAddress": MessageLookupByLibrary.simpleMessage("Email Address"),
    "emailHint": MessageLookupByLibrary.simpleMessage("you@example.com"),
    "emailNotVerifiedYet": MessageLookupByLibrary.simpleMessage(
      "Your email is not verified yet. Check your inbox and try again.",
    ),
    "emailUnavailable": MessageLookupByLibrary.simpleMessage(
      "Email address unavailable",
    ),
    "emailVerified": MessageLookupByLibrary.simpleMessage("Email verified"),
    "errorAccountDisabled": MessageLookupByLibrary.simpleMessage(
      "This account has been disabled.",
    ),
    "errorAccountExistsWithDifferentCredential":
        MessageLookupByLibrary.simpleMessage(
          "An account already exists with a different sign-in method.",
        ),
    "errorAiServiceUnavailable": MessageLookupByLibrary.simpleMessage(
      "The AI service is busy or failed to respond. Please try again in a moment.",
    ),
    "errorAuthenticationFailed": MessageLookupByLibrary.simpleMessage(
      "Authentication failed. Please try again.",
    ),
    "errorCancelled": MessageLookupByLibrary.simpleMessage("Cancelled."),
    "errorCredentialAlreadyInUse": MessageLookupByLibrary.simpleMessage(
      "This sign-in credential is already associated with another account.",
    ),
    "errorEmailAlreadyInUse": MessageLookupByLibrary.simpleMessage(
      "An account with this email already exists.",
    ),
    "errorEmailNotVerified": MessageLookupByLibrary.simpleMessage(
      "Please verify your email before continuing.",
    ),
    "errorExpiredActionCode": MessageLookupByLibrary.simpleMessage(
      "This verification link has expired.",
    ),
    "errorForbidden": MessageLookupByLibrary.simpleMessage(
      "You don\'t have permission to do that.",
    ),
    "errorInvalidCredentials": MessageLookupByLibrary.simpleMessage(
      "Incorrect email or password.",
    ),
    "errorInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid email address.",
    ),
    "errorInvalidInput": MessageLookupByLibrary.simpleMessage(
      "Please check your input.",
    ),
    "errorInvalidResponse": MessageLookupByLibrary.simpleMessage(
      "Unexpected response from the server.",
    ),
    "errorInvalidVerificationCode": MessageLookupByLibrary.simpleMessage(
      "The verification code is invalid.",
    ),
    "errorMealDescriptionRequired": MessageLookupByLibrary.simpleMessage(
      "Please describe your meal before analyzing.",
    ),
    "errorMealImageRequired": MessageLookupByLibrary.simpleMessage(
      "Please select or take a meal photo first.",
    ),
    "errorNetwork": MessageLookupByLibrary.simpleMessage(
      "No internet connection. Please try again.",
    ),
    "errorNotConfigured": MessageLookupByLibrary.simpleMessage(
      "This sign-in method is currently unavailable.",
    ),
    "errorNotFound": MessageLookupByLibrary.simpleMessage(
      "We couldn\'t find what you were looking for.",
    ),
    "errorPayloadTooLarge": MessageLookupByLibrary.simpleMessage(
      "The file is too large.",
    ),
    "errorRateLimited": MessageLookupByLibrary.simpleMessage(
      "Too many attempts. Please wait and try again.",
    ),
    "errorRequiresRecentLogin": MessageLookupByLibrary.simpleMessage(
      "Please log in again to complete this action.",
    ),
    "errorServer": MessageLookupByLibrary.simpleMessage(
      "Server error. Please try again later.",
    ),
    "errorTimeout": MessageLookupByLibrary.simpleMessage(
      "The request timed out. Please try again.",
    ),
    "errorUnauthorized": MessageLookupByLibrary.simpleMessage(
      "Your session has expired. Please log in.",
    ),
    "errorUnknown": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please try again.",
    ),
    "errorValidation": MessageLookupByLibrary.simpleMessage(
      "Please check your input.",
    ),
    "errorWeakPassword": MessageLookupByLibrary.simpleMessage(
      "Please choose a stronger password.",
    ),
    "failedToLoadNutritionCharts": MessageLookupByLibrary.simpleMessage(
      "Failed to load nutrition charts.",
    ),
    "fat": MessageLookupByLibrary.simpleMessage("Fat"),
    "fatLabel": MessageLookupByLibrary.simpleMessage("Fat"),
    "foodAllergies": MessageLookupByLibrary.simpleMessage("Food Allergies"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "forgotPasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "Enter the email linked to your account. We\'ll send you a link to reset your password.",
    ),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Forgot password?",
    ),
    "fullName": MessageLookupByLibrary.simpleMessage("Full Name"),
    "fullNameHint": MessageLookupByLibrary.simpleMessage("Enter your name"),
    "getStarted": MessageLookupByLibrary.simpleMessage("Get Started"),
    "glutenFreeDiet": MessageLookupByLibrary.simpleMessage("Gluten-Free"),
    "goodAfternoon": MessageLookupByLibrary.simpleMessage("Good afternoon"),
    "goodEvening": MessageLookupByLibrary.simpleMessage("Good evening"),
    "goodMorning": MessageLookupByLibrary.simpleMessage("Good morning"),
    "gramsWithPercent": m2,
    "gramsWithUnit": m3,
    "healthGoals": MessageLookupByLibrary.simpleMessage("Health Goals"),
    "healthScoreTitle": MessageLookupByLibrary.simpleMessage("Health Score"),
    "healthyAlternatives": MessageLookupByLibrary.simpleMessage(
      "Healthy Alternatives",
    ),
    "healthyAlternativesTitle": MessageLookupByLibrary.simpleMessage(
      "Healthy Alternatives",
    ),
    "helpSupport": MessageLookupByLibrary.simpleMessage("Help & Support"),
    "hidePassword": MessageLookupByLibrary.simpleMessage("Hide password"),
    "highProteinDiet": MessageLookupByLibrary.simpleMessage("High Protein"),
    "homeLoadError": MessageLookupByLibrary.simpleMessage(
      "Something went wrong.",
    ),
    "homeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Small steps make big changes.",
    ),
    "ingredientsTab": MessageLookupByLibrary.simpleMessage("Ingredients"),
    "kcal": MessageLookupByLibrary.simpleMessage("kcal"),
    "kcalPerDay": MessageLookupByLibrary.simpleMessage("kcal / day"),
    "ketoDiet": MessageLookupByLibrary.simpleMessage("Keto Diet"),
    "lactoseFreeDiet": MessageLookupByLibrary.simpleMessage("Lactose-Free"),
    "languageArabic": MessageLookupByLibrary.simpleMessage("العربية"),
    "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "languageLabel": MessageLookupByLibrary.simpleMessage("Language"),
    "login": MessageLookupByLibrary.simpleMessage("Log In"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Log in to continue your healthy journey",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Log out"),
    "lowSodiumDiet": MessageLookupByLibrary.simpleMessage("Low Sodium"),
    "lowSugarDiet": MessageLookupByLibrary.simpleMessage("Low Sugar"),
    "macronutrients": MessageLookupByLibrary.simpleMessage("Macronutrients"),
    "mealAnalyzedSuccess": MessageLookupByLibrary.simpleMessage(
      "Meal analyzed successfully.",
    ),
    "mealDetailsTitle": MessageLookupByLibrary.simpleMessage("Meal Details"),
    "mealHistory": MessageLookupByLibrary.simpleMessage("Meal History"),
    "mealHistoryLoginRequired": MessageLookupByLibrary.simpleMessage(
      "Please log in to view your meal history.",
    ),
    "mealInputImageTab": MessageLookupByLibrary.simpleMessage("Meal Photo"),
    "mealInputTextTab": MessageLookupByLibrary.simpleMessage("Describe Meal"),
    "mealPhotoPromptSubtitle": MessageLookupByLibrary.simpleMessage(
      "Choose a clear photo of your meal for accurate AI nutrition analysis.",
    ),
    "mealPhotoPromptTitle": MessageLookupByLibrary.simpleMessage(
      "Upload or take a meal photo",
    ),
    "mealSaved": MessageLookupByLibrary.simpleMessage("Meal Saved"),
    "mealSavedSuccess": MessageLookupByLibrary.simpleMessage(
      "Meal saved successfully.",
    ),
    "mealsTab": MessageLookupByLibrary.simpleMessage("Meals"),
    "mindfulSwapTip": MessageLookupByLibrary.simpleMessage("Mindful Swap Tip"),
    "monthPeriod": MessageLookupByLibrary.simpleMessage("Month"),
    "navCharts": MessageLookupByLibrary.simpleMessage("Charts"),
    "navChat": MessageLookupByLibrary.simpleMessage("AI Chat"),
    "navHistory": MessageLookupByLibrary.simpleMessage("History"),
    "navHome": MessageLookupByLibrary.simpleMessage("Home"),
    "navProfile": MessageLookupByLibrary.simpleMessage("Profile"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "noAlternatives": MessageLookupByLibrary.simpleMessage(
      "No alternatives match your search and preferences.",
    ),
    "noAnalysisData": MessageLookupByLibrary.simpleMessage(
      "No analysis data available.",
    ),
    "noMealDetails": MessageLookupByLibrary.simpleMessage(
      "No meal details available.",
    ),
    "noMealsAdded": MessageLookupByLibrary.simpleMessage("No meals added yet"),
    "noMealsForThisDay": MessageLookupByLibrary.simpleMessage(
      "No meals for this day",
    ),
    "notesHint": MessageLookupByLibrary.simpleMessage(
      "Add a note (optional)...",
    ),
    "notesLabel": MessageLookupByLibrary.simpleMessage("Notes"),
    "notificationMealReminders": MessageLookupByLibrary.simpleMessage(
      "Meal reminders",
    ),
    "notificationMealRemindersSubtitle": MessageLookupByLibrary.simpleMessage(
      "Get reminders at your usual meal times.",
    ),
    "notificationWaterReminders": MessageLookupByLibrary.simpleMessage(
      "Water reminders",
    ),
    "notificationWaterRemindersSubtitle": MessageLookupByLibrary.simpleMessage(
      "Stay on track with regular hydration reminders.",
    ),
    "notificationWeeklySummary": MessageLookupByLibrary.simpleMessage(
      "Weekly summary",
    ),
    "notificationWeeklySummarySubtitle": MessageLookupByLibrary.simpleMessage(
      "Receive a weekly overview of your nutrition progress.",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "nutritionChartsTitle": MessageLookupByLibrary.simpleMessage(
      "Nutrition Charts",
    ),
    "onboardingOneDescription": MessageLookupByLibrary.simpleMessage(
      "Simply describe your meal, and get instant analysis, plus healthy alternatives.",
    ),
    "onboardingOneTitle": MessageLookupByLibrary.simpleMessage(
      "AI-Powered\nNutrition Insights",
    ),
    "onboardingThreeDescription": MessageLookupByLibrary.simpleMessage(
      "Track your nutrition and make simple choices that support your goals.",
    ),
    "onboardingThreeTitle": MessageLookupByLibrary.simpleMessage(
      "Build Healthy Habits",
    ),
    "onboardingTwoDescription": MessageLookupByLibrary.simpleMessage(
      "Discover new recipes, explore healthy alternatives and build better habits.",
    ),
    "onboardingTwoTitle": MessageLookupByLibrary.simpleMessage(
      "Healthy Choices,\nMade Easy",
    ),
    "or": MessageLookupByLibrary.simpleMessage("OR"),
    "otherAllergyHint": MessageLookupByLibrary.simpleMessage(
      "Describe the allergy",
    ),
    "otherAllergyRequired": MessageLookupByLibrary.simpleMessage(
      "Describe your other allergy to continue.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordHint": MessageLookupByLibrary.simpleMessage("Enter password"),
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "Personal Information",
    ),
    "photoCredit": m4,
    "preferencesSaveError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t save preferences. Please try again.",
    ),
    "preferencesSaved": MessageLookupByLibrary.simpleMessage(
      "Preferences saved.",
    ),
    "profileLoadError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load profile. Please try again.",
    ),
    "profileSaveError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t save profile. Please try again.",
    ),
    "profileSettingsTitle": MessageLookupByLibrary.simpleMessage(
      "Profile & Settings",
    ),
    "protein": MessageLookupByLibrary.simpleMessage("Protein"),
    "proteinLabel": MessageLookupByLibrary.simpleMessage("Protein"),
    "quickActions": MessageLookupByLibrary.simpleMessage("Quick Actions"),
    "quickSelect": MessageLookupByLibrary.simpleMessage("Quick select"),
    "recentMeals": MessageLookupByLibrary.simpleMessage("Recent Meals"),
    "removePhoto": MessageLookupByLibrary.simpleMessage("Remove photo"),
    "resendVerificationLink": MessageLookupByLibrary.simpleMessage(
      "Resend verification link",
    ),
    "resetLinkSent": MessageLookupByLibrary.simpleMessage(
      "If this email is registered, a reset link has been sent.",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "saveAndContinue": MessageLookupByLibrary.simpleMessage("Save & Continue"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Save Changes"),
    "saveMeal": MessageLookupByLibrary.simpleMessage("Save Meal"),
    "savePreferences": MessageLookupByLibrary.simpleMessage("Save Preferences"),
    "scanImage": MessageLookupByLibrary.simpleMessage("Scan Image"),
    "searchHint": MessageLookupByLibrary.simpleMessage(
      "Search for meals, recipes or nutrients...",
    ),
    "searchIngredientHint": MessageLookupByLibrary.simpleMessage(
      "Search for an ingredient...",
    ),
    "searchMealHint": MessageLookupByLibrary.simpleMessage(
      "Search for a meal...",
    ),
    "searchSnackHint": MessageLookupByLibrary.simpleMessage(
      "Search for a snack...",
    ),
    "selectImageSource": MessageLookupByLibrary.simpleMessage(
      "Select Image Source",
    ),
    "sendMessage": MessageLookupByLibrary.simpleMessage("Send message"),
    "sendResetLink": MessageLookupByLibrary.simpleMessage("Send reset link"),
    "setupStepOneOfTwo": MessageLookupByLibrary.simpleMessage("Step 1 of 2"),
    "setupStepTwoOfTwo": MessageLookupByLibrary.simpleMessage("Step 2 of 2"),
    "showPassword": MessageLookupByLibrary.simpleMessage("Show password"),
    "signUp": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "signedInAs": m5,
    "signedInSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Signed in successfully.",
    ),
    "signupSubtitle": MessageLookupByLibrary.simpleMessage(
      "Start your journey to a healthier you",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "skipForNow": MessageLookupByLibrary.simpleMessage("Skip for now"),
    "snacksTab": MessageLookupByLibrary.simpleMessage("Snacks"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please try again.",
    ),
    "splashTagline": MessageLookupByLibrary.simpleMessage(
      "Better Food\nBrighter You",
    ),
    "takePhoto": MessageLookupByLibrary.simpleMessage("Take Photo"),
    "testScreenTitle": MessageLookupByLibrary.simpleMessage("Test Screen"),
    "today": MessageLookupByLibrary.simpleMessage("Today"),
    "todaysCalories": MessageLookupByLibrary.simpleMessage("Today\'s Calories"),
    "totalCalories": MessageLookupByLibrary.simpleMessage("Total Calories"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Try again"),
    "unknownUser": MessageLookupByLibrary.simpleMessage("user"),
    "useAnotherAccount": MessageLookupByLibrary.simpleMessage(
      "Use another account",
    ),
    "validationCapitalLetter": MessageLookupByLibrary.simpleMessage(
      "Must contain at least one capital letter",
    ),
    "validationInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "Invalid email address",
    ),
    "validationMaxLength": m6,
    "validationMinLength": m7,
    "validationNumber": MessageLookupByLibrary.simpleMessage(
      "Must contain at least one number",
    ),
    "validationRequired": MessageLookupByLibrary.simpleMessage(
      "This field is required",
    ),
    "validationValidName": MessageLookupByLibrary.simpleMessage(
      "Enter a valid name",
    ),
    "veganDiet": MessageLookupByLibrary.simpleMessage("Vegan"),
    "vegetarianDiet": MessageLookupByLibrary.simpleMessage("Vegetarian"),
    "verificationEmailSent": MessageLookupByLibrary.simpleMessage(
      "Verification email sent.",
    ),
    "verifiedEmailAction": MessageLookupByLibrary.simpleMessage(
      "I\'ve verified my email",
    ),
    "verifyEmailSubtitle": MessageLookupByLibrary.simpleMessage(
      "We sent a verification link to:",
    ),
    "verifyEmailTitle": MessageLookupByLibrary.simpleMessage(
      "Verify your email",
    ),
    "viewAll": MessageLookupByLibrary.simpleMessage("View All"),
    "viewFullImage": MessageLookupByLibrary.simpleMessage("View full image"),
    "weekPeriod": MessageLookupByLibrary.simpleMessage("Week"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("Welcome Back"),
    "yourEmailVerified": MessageLookupByLibrary.simpleMessage(
      "Your email is verified.",
    ),
  };
}
