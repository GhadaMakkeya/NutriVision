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

  static String m0(email) => "Signed in as ${email}";

  static String m1(count) =>
      "${Intl.plural(count, one: 'Must be less than one character', other: 'Must be less than ${count} characters')}";

  static String m2(count) =>
      "${Intl.plural(count, one: 'Must be at least one character', other: 'Must be at least ${count} characters')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "addMeal": MessageLookupByLibrary.simpleMessage("Add Meal"),
    "aiAnalysis": MessageLookupByLibrary.simpleMessage("AI Analysis"),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account?",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("NutriVision"),
    "backToLogin": MessageLookupByLibrary.simpleMessage("Back to log in"),
    "carbs": MessageLookupByLibrary.simpleMessage("Carbs"),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "createAccount": MessageLookupByLibrary.simpleMessage("Create Account"),
    "dontHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account?",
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
    "fat": MessageLookupByLibrary.simpleMessage("Fat"),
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
    "goodMorning": MessageLookupByLibrary.simpleMessage("Good morning"),
    "healthyAlternatives": MessageLookupByLibrary.simpleMessage(
      "Healthy Alternatives",
    ),
    "hidePassword": MessageLookupByLibrary.simpleMessage("Hide password"),
    "homeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Small steps make big changes.",
    ),
    "kcal": MessageLookupByLibrary.simpleMessage("kcal"),
    "languageArabic": MessageLookupByLibrary.simpleMessage("العربية"),
    "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "languageLabel": MessageLookupByLibrary.simpleMessage("Language"),
    "login": MessageLookupByLibrary.simpleMessage("Log In"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Log in to continue your healthy journey",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Log out"),
    "navCharts": MessageLookupByLibrary.simpleMessage("Charts"),
    "navHistory": MessageLookupByLibrary.simpleMessage("History"),
    "navHome": MessageLookupByLibrary.simpleMessage("Home"),
    "navProfile": MessageLookupByLibrary.simpleMessage("Profile"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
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
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordHint": MessageLookupByLibrary.simpleMessage("Enter password"),
    "protein": MessageLookupByLibrary.simpleMessage("Protein"),
    "quickActions": MessageLookupByLibrary.simpleMessage("Quick Actions"),
    "recentMeals": MessageLookupByLibrary.simpleMessage("Recent Meals"),
    "resendVerificationLink": MessageLookupByLibrary.simpleMessage(
      "Resend verification link",
    ),
    "resetLinkSent": MessageLookupByLibrary.simpleMessage(
      "If this email is registered, a reset link has been sent.",
    ),
    "searchHint": MessageLookupByLibrary.simpleMessage(
      "Search for meals, recipes or nutrients...",
    ),
    "sendResetLink": MessageLookupByLibrary.simpleMessage("Send reset link"),
    "showPassword": MessageLookupByLibrary.simpleMessage("Show password"),
    "signUp": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "signedInAs": m0,
    "signedInSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Signed in successfully.",
    ),
    "signupSubtitle": MessageLookupByLibrary.simpleMessage(
      "Start your journey to a healthier you",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "splashTagline": MessageLookupByLibrary.simpleMessage(
      "Better Food\nBrighter You",
    ),
    "testScreenTitle": MessageLookupByLibrary.simpleMessage("Test Screen"),
    "todaysCalories": MessageLookupByLibrary.simpleMessage("Today\'s Calories"),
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
    "validationMaxLength": m1,
    "validationMinLength": m2,
    "validationNumber": MessageLookupByLibrary.simpleMessage(
      "Must contain at least one number",
    ),
    "validationRequired": MessageLookupByLibrary.simpleMessage(
      "This field is required",
    ),
    "validationValidName": MessageLookupByLibrary.simpleMessage(
      "Enter a valid name",
    ),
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
    "welcomeBack": MessageLookupByLibrary.simpleMessage("Welcome Back"),
    "yourEmailVerified": MessageLookupByLibrary.simpleMessage(
      "Your email is verified.",
    ),
  };
}
