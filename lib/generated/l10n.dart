// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `NutriVision`
  String get appName {
    return Intl.message('NutriVision', name: 'appName', desc: '', args: []);
  }

  /// `Better Food\nBrighter You`
  String get splashTagline {
    return Intl.message(
      'Better Food\nBrighter You',
      name: 'splashTagline',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get languageLabel {
    return Intl.message('Language', name: 'languageLabel', desc: '', args: []);
  }

  /// `English`
  String get languageEnglish {
    return Intl.message('English', name: 'languageEnglish', desc: '', args: []);
  }

  /// `العربية`
  String get languageArabic {
    return Intl.message('العربية', name: 'languageArabic', desc: '', args: []);
  }

  /// `Preferences`
  String get appSettingsPreferences {
    return Intl.message(
      'Preferences',
      name: 'appSettingsPreferences',
      desc: '',
      args: [],
    );
  }

  /// `Theme`
  String get appSettingsTheme {
    return Intl.message('Theme', name: 'appSettingsTheme', desc: '', args: []);
  }

  /// `System`
  String get appSettingsThemeSystem {
    return Intl.message(
      'System',
      name: 'appSettingsThemeSystem',
      desc: '',
      args: [],
    );
  }

  /// `Light`
  String get appSettingsThemeLight {
    return Intl.message(
      'Light',
      name: 'appSettingsThemeLight',
      desc: '',
      args: [],
    );
  }

  /// `Dark`
  String get appSettingsThemeDark {
    return Intl.message(
      'Dark',
      name: 'appSettingsThemeDark',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get appSettingsAbout {
    return Intl.message('About', name: 'appSettingsAbout', desc: '', args: []);
  }

  /// `App name`
  String get appSettingsAppName {
    return Intl.message(
      'App name',
      name: 'appSettingsAppName',
      desc: '',
      args: [],
    );
  }

  /// `Version`
  String get appSettingsVersion {
    return Intl.message(
      'Version',
      name: 'appSettingsVersion',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get accountSectionTitle {
    return Intl.message(
      'Account',
      name: 'accountSectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Switch account`
  String get accountSwitch {
    return Intl.message(
      'Switch account',
      name: 'accountSwitch',
      desc: '',
      args: [],
    );
  }

  /// `Sign out`
  String get accountSignOut {
    return Intl.message('Sign out', name: 'accountSignOut', desc: '', args: []);
  }

  /// `Sign out?`
  String get accountSignOutConfirmationTitle {
    return Intl.message(
      'Sign out?',
      name: 'accountSignOutConfirmationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to sign out of your account?`
  String get accountSignOutConfirmationMessage {
    return Intl.message(
      'Are you sure you want to sign out of your account?',
      name: 'accountSignOutConfirmationMessage',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't sign out. Please try again.`
  String get accountSignOutFailure {
    return Intl.message(
      'Couldn\'t sign out. Please try again.',
      name: 'accountSignOutFailure',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Get Started`
  String get getStarted {
    return Intl.message('Get Started', name: 'getStarted', desc: '', args: []);
  }

  /// `AI-Powered\nNutrition Insights`
  String get onboardingOneTitle {
    return Intl.message(
      'AI-Powered\nNutrition Insights',
      name: 'onboardingOneTitle',
      desc: '',
      args: [],
    );
  }

  /// `Simply describe your meal, and get instant analysis, plus healthy alternatives.`
  String get onboardingOneDescription {
    return Intl.message(
      'Simply describe your meal, and get instant analysis, plus healthy alternatives.',
      name: 'onboardingOneDescription',
      desc: '',
      args: [],
    );
  }

  /// `Healthy Choices,\nMade Easy`
  String get onboardingTwoTitle {
    return Intl.message(
      'Healthy Choices,\nMade Easy',
      name: 'onboardingTwoTitle',
      desc: '',
      args: [],
    );
  }

  /// `Discover new recipes, explore healthy alternatives and build better habits.`
  String get onboardingTwoDescription {
    return Intl.message(
      'Discover new recipes, explore healthy alternatives and build better habits.',
      name: 'onboardingTwoDescription',
      desc: '',
      args: [],
    );
  }

  /// `Build Healthy Habits`
  String get onboardingThreeTitle {
    return Intl.message(
      'Build Healthy Habits',
      name: 'onboardingThreeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Track your nutrition and make simple choices that support your goals.`
  String get onboardingThreeDescription {
    return Intl.message(
      'Track your nutrition and make simple choices that support your goals.',
      name: 'onboardingThreeDescription',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back`
  String get welcomeBack {
    return Intl.message(
      'Welcome Back',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Log in to continue your healthy journey`
  String get loginSubtitle {
    return Intl.message(
      'Log in to continue your healthy journey',
      name: 'loginSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `you@example.com`
  String get emailHint {
    return Intl.message(
      'you@example.com',
      name: 'emailHint',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Enter password`
  String get passwordHint {
    return Intl.message(
      'Enter password',
      name: 'passwordHint',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get login {
    return Intl.message('Log In', name: 'login', desc: '', args: []);
  }

  /// `Don't have an account?`
  String get dontHaveAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dontHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Create Account`
  String get createAccount {
    return Intl.message(
      'Create Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Start your journey to a healthier you`
  String get signupSubtitle {
    return Intl.message(
      'Start your journey to a healthier you',
      name: 'signupSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get fullName {
    return Intl.message('Full Name', name: 'fullName', desc: '', args: []);
  }

  /// `Enter your name`
  String get fullNameHint {
    return Intl.message(
      'Enter your name',
      name: 'fullNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get continueWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'continueWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `OR`
  String get or {
    return Intl.message('OR', name: 'or', desc: '', args: []);
  }

  /// `Already have an account?`
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get forgotPasswordTitle {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Enter the email linked to your account. We'll send you a link to reset your password.`
  String get forgotPasswordSubtitle {
    return Intl.message(
      'Enter the email linked to your account. We\'ll send you a link to reset your password.',
      name: 'forgotPasswordSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Send reset link`
  String get sendResetLink {
    return Intl.message(
      'Send reset link',
      name: 'sendResetLink',
      desc: '',
      args: [],
    );
  }

  /// `If this email is registered, a reset link has been sent.`
  String get resetLinkSent {
    return Intl.message(
      'If this email is registered, a reset link has been sent.',
      name: 'resetLinkSent',
      desc: '',
      args: [],
    );
  }

  /// `Back to log in`
  String get backToLogin {
    return Intl.message(
      'Back to log in',
      name: 'backToLogin',
      desc: '',
      args: [],
    );
  }

  /// `Verify your email`
  String get verifyEmailTitle {
    return Intl.message(
      'Verify your email',
      name: 'verifyEmailTitle',
      desc: '',
      args: [],
    );
  }

  /// `We sent a verification link to:`
  String get verifyEmailSubtitle {
    return Intl.message(
      'We sent a verification link to:',
      name: 'verifyEmailSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email address unavailable`
  String get emailUnavailable {
    return Intl.message(
      'Email address unavailable',
      name: 'emailUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `I've verified my email`
  String get verifiedEmailAction {
    return Intl.message(
      'I\'ve verified my email',
      name: 'verifiedEmailAction',
      desc: '',
      args: [],
    );
  }

  /// `Email verified`
  String get emailVerified {
    return Intl.message(
      'Email verified',
      name: 'emailVerified',
      desc: '',
      args: [],
    );
  }

  /// `Resend verification link`
  String get resendVerificationLink {
    return Intl.message(
      'Resend verification link',
      name: 'resendVerificationLink',
      desc: '',
      args: [],
    );
  }

  /// `Use another account`
  String get useAnotherAccount {
    return Intl.message(
      'Use another account',
      name: 'useAnotherAccount',
      desc: '',
      args: [],
    );
  }

  /// `Signed in successfully.`
  String get signedInSuccessfully {
    return Intl.message(
      'Signed in successfully.',
      name: 'signedInSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Verification email sent.`
  String get verificationEmailSent {
    return Intl.message(
      'Verification email sent.',
      name: 'verificationEmailSent',
      desc: '',
      args: [],
    );
  }

  /// `Your email is verified.`
  String get yourEmailVerified {
    return Intl.message(
      'Your email is verified.',
      name: 'yourEmailVerified',
      desc: '',
      args: [],
    );
  }

  /// `Your email is not verified yet. Check your inbox and try again.`
  String get emailNotVerifiedYet {
    return Intl.message(
      'Your email is not verified yet. Check your inbox and try again.',
      name: 'emailNotVerifiedYet',
      desc: '',
      args: [],
    );
  }

  /// `Test Screen`
  String get testScreenTitle {
    return Intl.message(
      'Test Screen',
      name: 'testScreenTitle',
      desc: '',
      args: [],
    );
  }

  /// `Signed in as {email}`
  String signedInAs(String email) {
    return Intl.message(
      'Signed in as $email',
      name: 'signedInAs',
      desc: '',
      args: [email],
    );
  }

  /// `user`
  String get unknownUser {
    return Intl.message('user', name: 'unknownUser', desc: '', args: []);
  }

  /// `Log out`
  String get logout {
    return Intl.message('Log out', name: 'logout', desc: '', args: []);
  }

  /// `Show password`
  String get showPassword {
    return Intl.message(
      'Show password',
      name: 'showPassword',
      desc: '',
      args: [],
    );
  }

  /// `Hide password`
  String get hidePassword {
    return Intl.message(
      'Hide password',
      name: 'hidePassword',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get validationRequired {
    return Intl.message(
      'This field is required',
      name: 'validationRequired',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{Must be at least one character} other{Must be at least {count} characters}}`
  String validationMinLength(int count) {
    return Intl.plural(
      count,
      one: 'Must be at least one character',
      other: 'Must be at least $count characters',
      name: 'validationMinLength',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{Must be less than one character} other{Must be less than {count} characters}}`
  String validationMaxLength(int count) {
    return Intl.plural(
      count,
      one: 'Must be less than one character',
      other: 'Must be less than $count characters',
      name: 'validationMaxLength',
      desc: '',
      args: [count],
    );
  }

  /// `Invalid email address`
  String get validationInvalidEmail {
    return Intl.message(
      'Invalid email address',
      name: 'validationInvalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Must contain at least one capital letter`
  String get validationCapitalLetter {
    return Intl.message(
      'Must contain at least one capital letter',
      name: 'validationCapitalLetter',
      desc: '',
      args: [],
    );
  }

  /// `Must contain at least one number`
  String get validationNumber {
    return Intl.message(
      'Must contain at least one number',
      name: 'validationNumber',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid name`
  String get validationValidName {
    return Intl.message(
      'Enter a valid name',
      name: 'validationValidName',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection. Please try again.`
  String get errorNetwork {
    return Intl.message(
      'No internet connection. Please try again.',
      name: 'errorNetwork',
      desc: '',
      args: [],
    );
  }

  /// `The request timed out. Please try again.`
  String get errorTimeout {
    return Intl.message(
      'The request timed out. Please try again.',
      name: 'errorTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled.`
  String get errorCancelled {
    return Intl.message(
      'Cancelled.',
      name: 'errorCancelled',
      desc: '',
      args: [],
    );
  }

  /// `Your session has expired. Please log in.`
  String get errorUnauthorized {
    return Intl.message(
      'Your session has expired. Please log in.',
      name: 'errorUnauthorized',
      desc: '',
      args: [],
    );
  }

  /// `You don't have permission to do that.`
  String get errorForbidden {
    return Intl.message(
      'You don\'t have permission to do that.',
      name: 'errorForbidden',
      desc: '',
      args: [],
    );
  }

  /// `We couldn't find what you were looking for.`
  String get errorNotFound {
    return Intl.message(
      'We couldn\'t find what you were looking for.',
      name: 'errorNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Too many attempts. Please wait and try again.`
  String get errorRateLimited {
    return Intl.message(
      'Too many attempts. Please wait and try again.',
      name: 'errorRateLimited',
      desc: '',
      args: [],
    );
  }

  /// `Please check your input.`
  String get errorValidation {
    return Intl.message(
      'Please check your input.',
      name: 'errorValidation',
      desc: '',
      args: [],
    );
  }

  /// `The file is too large.`
  String get errorPayloadTooLarge {
    return Intl.message(
      'The file is too large.',
      name: 'errorPayloadTooLarge',
      desc: '',
      args: [],
    );
  }

  /// `Server error. Please try again later.`
  String get errorServer {
    return Intl.message(
      'Server error. Please try again later.',
      name: 'errorServer',
      desc: '',
      args: [],
    );
  }

  /// `The AI service is busy or failed to respond. Please try again in a moment.`
  String get errorAiServiceUnavailable {
    return Intl.message(
      'The AI service is busy or failed to respond. Please try again in a moment.',
      name: 'errorAiServiceUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected response from the server.`
  String get errorInvalidResponse {
    return Intl.message(
      'Unexpected response from the server.',
      name: 'errorInvalidResponse',
      desc: '',
      args: [],
    );
  }

  /// `This sign-in method is currently unavailable.`
  String get errorNotConfigured {
    return Intl.message(
      'This sign-in method is currently unavailable.',
      name: 'errorNotConfigured',
      desc: '',
      args: [],
    );
  }

  /// `Please check your input.`
  String get errorInvalidInput {
    return Intl.message(
      'Please check your input.',
      name: 'errorInvalidInput',
      desc: '',
      args: [],
    );
  }

  /// `Please select or take a meal photo first.`
  String get errorMealImageRequired {
    return Intl.message(
      'Please select or take a meal photo first.',
      name: 'errorMealImageRequired',
      desc: '',
      args: [],
    );
  }

  /// `Please describe your meal before analyzing.`
  String get errorMealDescriptionRequired {
    return Intl.message(
      'Please describe your meal before analyzing.',
      name: 'errorMealDescriptionRequired',
      desc: '',
      args: [],
    );
  }

  /// `Add Meal`
  String get addMealTitle {
    return Intl.message('Add Meal', name: 'addMealTitle', desc: '', args: []);
  }

  /// `Describe Meal`
  String get mealInputTextTab {
    return Intl.message(
      'Describe Meal',
      name: 'mealInputTextTab',
      desc: '',
      args: [],
    );
  }

  /// `Meal Photo`
  String get mealInputImageTab {
    return Intl.message(
      'Meal Photo',
      name: 'mealInputImageTab',
      desc: '',
      args: [],
    );
  }

  /// `Describe your meal`
  String get describeMealLabel {
    return Intl.message(
      'Describe your meal',
      name: 'describeMealLabel',
      desc: '',
      args: [],
    );
  }

  /// `(e.g. grilled chicken with rice and vegetables)`
  String get describeMealHint {
    return Intl.message(
      '(e.g. grilled chicken with rice and vegetables)',
      name: 'describeMealHint',
      desc: '',
      args: [],
    );
  }

  /// `Upload or take a meal photo`
  String get mealPhotoPromptTitle {
    return Intl.message(
      'Upload or take a meal photo',
      name: 'mealPhotoPromptTitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose a clear photo of your meal for accurate AI nutrition analysis.`
  String get mealPhotoPromptSubtitle {
    return Intl.message(
      'Choose a clear photo of your meal for accurate AI nutrition analysis.',
      name: 'mealPhotoPromptSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Change Photo`
  String get changePhoto {
    return Intl.message(
      'Change Photo',
      name: 'changePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Remove photo`
  String get removePhoto {
    return Intl.message(
      'Remove photo',
      name: 'removePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Analyze with AI`
  String get analyzeWithAi {
    return Intl.message(
      'Analyze with AI',
      name: 'analyzeWithAi',
      desc: '',
      args: [],
    );
  }

  /// `Scan Image`
  String get scanImage {
    return Intl.message('Scan Image', name: 'scanImage', desc: '', args: []);
  }

  /// `Select Image Source`
  String get selectImageSource {
    return Intl.message(
      'Select Image Source',
      name: 'selectImageSource',
      desc: '',
      args: [],
    );
  }

  /// `Take Photo`
  String get takePhoto {
    return Intl.message('Take Photo', name: 'takePhoto', desc: '', args: []);
  }

  /// `Choose from Gallery`
  String get chooseFromGallery {
    return Intl.message(
      'Choose from Gallery',
      name: 'chooseFromGallery',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Meal analyzed successfully.`
  String get mealAnalyzedSuccess {
    return Intl.message(
      'Meal analyzed successfully.',
      name: 'mealAnalyzedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `AI Analysis Result`
  String get aiAnalysisResultTitle {
    return Intl.message(
      'AI Analysis Result',
      name: 'aiAnalysisResultTitle',
      desc: '',
      args: [],
    );
  }

  /// `View full image`
  String get viewFullImage {
    return Intl.message(
      'View full image',
      name: 'viewFullImage',
      desc: '',
      args: [],
    );
  }

  /// `No analysis data available.`
  String get noAnalysisData {
    return Intl.message(
      'No analysis data available.',
      name: 'noAnalysisData',
      desc: '',
      args: [],
    );
  }

  /// `{value} kcal`
  String caloriesWithUnit(String value) {
    return Intl.message(
      '$value kcal',
      name: 'caloriesWithUnit',
      desc: '',
      args: [value],
    );
  }

  /// `{value}g`
  String gramsWithUnit(String value) {
    return Intl.message(
      '${value}g',
      name: 'gramsWithUnit',
      desc: '',
      args: [value],
    );
  }

  /// `{grams}g ({percent}%)`
  String gramsWithPercent(String grams, String percent) {
    return Intl.message(
      '${grams}g ($percent%)',
      name: 'gramsWithPercent',
      desc: '',
      args: [grams, percent],
    );
  }

  /// `Protein`
  String get proteinLabel {
    return Intl.message('Protein', name: 'proteinLabel', desc: '', args: []);
  }

  /// `Carbs`
  String get carbsLabel {
    return Intl.message('Carbs', name: 'carbsLabel', desc: '', args: []);
  }

  /// `Fat`
  String get fatLabel {
    return Intl.message('Fat', name: 'fatLabel', desc: '', args: []);
  }

  /// `Health Score`
  String get healthScoreTitle {
    return Intl.message(
      'Health Score',
      name: 'healthScoreTitle',
      desc: '',
      args: [],
    );
  }

  /// `AI Advice`
  String get aiAdviceTitle {
    return Intl.message('AI Advice', name: 'aiAdviceTitle', desc: '', args: []);
  }

  /// `Healthy Alternatives`
  String get healthyAlternativesTitle {
    return Intl.message(
      'Healthy Alternatives',
      name: 'healthyAlternativesTitle',
      desc: '',
      args: [],
    );
  }

  /// `Analyzing this alternative...`
  String get analyzingAlternative {
    return Intl.message(
      'Analyzing this alternative...',
      name: 'analyzingAlternative',
      desc: '',
      args: [],
    );
  }

  /// `Photo by {author}`
  String photoCredit(String author) {
    return Intl.message(
      'Photo by $author',
      name: 'photoCredit',
      desc: '',
      args: [author],
    );
  }

  /// `Save Meal`
  String get saveMeal {
    return Intl.message('Save Meal', name: 'saveMeal', desc: '', args: []);
  }

  /// `Meal Saved`
  String get mealSaved {
    return Intl.message('Meal Saved', name: 'mealSaved', desc: '', args: []);
  }

  /// `Meal saved successfully.`
  String get mealSavedSuccess {
    return Intl.message(
      'Meal saved successfully.',
      name: 'mealSavedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Meal Details`
  String get mealDetailsTitle {
    return Intl.message(
      'Meal Details',
      name: 'mealDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `No meal details available.`
  String get noMealDetails {
    return Intl.message(
      'No meal details available.',
      name: 'noMealDetails',
      desc: '',
      args: [],
    );
  }

  /// `Detailed Nutrition`
  String get detailedNutritionTitle {
    return Intl.message(
      'Detailed Nutrition',
      name: 'detailedNutritionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get notesLabel {
    return Intl.message('Notes', name: 'notesLabel', desc: '', args: []);
  }

  /// `Add a note (optional)...`
  String get notesHint {
    return Intl.message(
      'Add a note (optional)...',
      name: 'notesHint',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get saveChanges {
    return Intl.message(
      'Save Changes',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Analyzed Meal`
  String get defaultMealName {
    return Intl.message(
      'Analyzed Meal',
      name: 'defaultMealName',
      desc: '',
      args: [],
    );
  }

  /// `An account with this email already exists.`
  String get errorEmailAlreadyInUse {
    return Intl.message(
      'An account with this email already exists.',
      name: 'errorEmailAlreadyInUse',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email address.`
  String get errorInvalidEmail {
    return Intl.message(
      'Please enter a valid email address.',
      name: 'errorInvalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please choose a stronger password.`
  String get errorWeakPassword {
    return Intl.message(
      'Please choose a stronger password.',
      name: 'errorWeakPassword',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect email or password.`
  String get errorInvalidCredentials {
    return Intl.message(
      'Incorrect email or password.',
      name: 'errorInvalidCredentials',
      desc: '',
      args: [],
    );
  }

  /// `Authentication failed. Please try again.`
  String get errorAuthenticationFailed {
    return Intl.message(
      'Authentication failed. Please try again.',
      name: 'errorAuthenticationFailed',
      desc: '',
      args: [],
    );
  }

  /// `Please verify your email before continuing.`
  String get errorEmailNotVerified {
    return Intl.message(
      'Please verify your email before continuing.',
      name: 'errorEmailNotVerified',
      desc: '',
      args: [],
    );
  }

  /// `Please log in again to complete this action.`
  String get errorRequiresRecentLogin {
    return Intl.message(
      'Please log in again to complete this action.',
      name: 'errorRequiresRecentLogin',
      desc: '',
      args: [],
    );
  }

  /// `This account has been disabled.`
  String get errorAccountDisabled {
    return Intl.message(
      'This account has been disabled.',
      name: 'errorAccountDisabled',
      desc: '',
      args: [],
    );
  }

  /// `An account already exists with a different sign-in method.`
  String get errorAccountExistsWithDifferentCredential {
    return Intl.message(
      'An account already exists with a different sign-in method.',
      name: 'errorAccountExistsWithDifferentCredential',
      desc: '',
      args: [],
    );
  }

  /// `This sign-in credential is already associated with another account.`
  String get errorCredentialAlreadyInUse {
    return Intl.message(
      'This sign-in credential is already associated with another account.',
      name: 'errorCredentialAlreadyInUse',
      desc: '',
      args: [],
    );
  }

  /// `The verification code is invalid.`
  String get errorInvalidVerificationCode {
    return Intl.message(
      'The verification code is invalid.',
      name: 'errorInvalidVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `This verification link has expired.`
  String get errorExpiredActionCode {
    return Intl.message(
      'This verification link has expired.',
      name: 'errorExpiredActionCode',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again.`
  String get errorUnknown {
    return Intl.message(
      'Something went wrong. Please try again.',
      name: 'errorUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Good morning`
  String get goodMorning {
    return Intl.message(
      'Good morning',
      name: 'goodMorning',
      desc: '',
      args: [],
    );
  }

  /// `Good afternoon`
  String get goodAfternoon {
    return Intl.message(
      'Good afternoon',
      name: 'goodAfternoon',
      desc: '',
      args: [],
    );
  }

  /// `Good evening`
  String get goodEvening {
    return Intl.message(
      'Good evening',
      name: 'goodEvening',
      desc: '',
      args: [],
    );
  }

  /// `Small steps make big changes.`
  String get homeSubtitle {
    return Intl.message(
      'Small steps make big changes.',
      name: 'homeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Search for meals, recipes or nutrients...`
  String get searchHint {
    return Intl.message(
      'Search for meals, recipes or nutrients...',
      name: 'searchHint',
      desc: '',
      args: [],
    );
  }

  /// `Today's Calories`
  String get todaysCalories {
    return Intl.message(
      'Today\'s Calories',
      name: 'todaysCalories',
      desc: '',
      args: [],
    );
  }

  /// `kcal`
  String get kcal {
    return Intl.message('kcal', name: 'kcal', desc: '', args: []);
  }

  /// `Protein`
  String get protein {
    return Intl.message('Protein', name: 'protein', desc: '', args: []);
  }

  /// `Carbs`
  String get carbs {
    return Intl.message('Carbs', name: 'carbs', desc: '', args: []);
  }

  /// `Fat`
  String get fat {
    return Intl.message('Fat', name: 'fat', desc: '', args: []);
  }

  /// `Quick Actions`
  String get quickActions {
    return Intl.message(
      'Quick Actions',
      name: 'quickActions',
      desc: '',
      args: [],
    );
  }

  /// `Add Meal`
  String get addMeal {
    return Intl.message('Add Meal', name: 'addMeal', desc: '', args: []);
  }

  /// `AI Analysis`
  String get aiAnalysis {
    return Intl.message('AI Analysis', name: 'aiAnalysis', desc: '', args: []);
  }

  /// `Healthy Alternatives`
  String get healthyAlternatives {
    return Intl.message(
      'Healthy Alternatives',
      name: 'healthyAlternatives',
      desc: '',
      args: [],
    );
  }

  /// `Dietary Preferences`
  String get dietaryPreferencesTitle {
    return Intl.message(
      'Dietary Preferences',
      name: 'dietaryPreferencesTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tell us about your diet`
  String get dietaryIntroTitle {
    return Intl.message(
      'Tell us about your diet',
      name: 'dietaryIntroTitle',
      desc: '',
      args: [],
    );
  }

  /// `This helps us provide better recipes and healthy alternatives based on your needs.`
  String get dietaryIntroSubtitle {
    return Intl.message(
      'This helps us provide better recipes and healthy alternatives based on your needs.',
      name: 'dietaryIntroSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose any`
  String get chooseAny {
    return Intl.message('Choose any', name: 'chooseAny', desc: '', args: []);
  }

  /// `Vegetarian`
  String get vegetarianDiet {
    return Intl.message(
      'Vegetarian',
      name: 'vegetarianDiet',
      desc: '',
      args: [],
    );
  }

  /// `Vegan`
  String get veganDiet {
    return Intl.message('Vegan', name: 'veganDiet', desc: '', args: []);
  }

  /// `Gluten-Free`
  String get glutenFreeDiet {
    return Intl.message(
      'Gluten-Free',
      name: 'glutenFreeDiet',
      desc: '',
      args: [],
    );
  }

  /// `Lactose-Free`
  String get lactoseFreeDiet {
    return Intl.message(
      'Lactose-Free',
      name: 'lactoseFreeDiet',
      desc: '',
      args: [],
    );
  }

  /// `Low Sugar`
  String get lowSugarDiet {
    return Intl.message('Low Sugar', name: 'lowSugarDiet', desc: '', args: []);
  }

  /// `Low Sodium`
  String get lowSodiumDiet {
    return Intl.message(
      'Low Sodium',
      name: 'lowSodiumDiet',
      desc: '',
      args: [],
    );
  }

  /// `High Protein`
  String get highProteinDiet {
    return Intl.message(
      'High Protein',
      name: 'highProteinDiet',
      desc: '',
      args: [],
    );
  }

  /// `Keto Diet`
  String get ketoDiet {
    return Intl.message('Keto Diet', name: 'ketoDiet', desc: '', args: []);
  }

  /// `Vegetarian and Vegan can't be selected together.`
  String get dietaryConflictHint {
    return Intl.message(
      'Vegetarian and Vegan can\'t be selected together.',
      name: 'dietaryConflictHint',
      desc: '',
      args: [],
    );
  }

  /// `Food Allergies`
  String get foodAllergies {
    return Intl.message(
      'Food Allergies',
      name: 'foodAllergies',
      desc: '',
      args: [],
    );
  }

  /// `Peanuts`
  String get allergyPeanuts {
    return Intl.message('Peanuts', name: 'allergyPeanuts', desc: '', args: []);
  }

  /// `Milk`
  String get allergyMilk {
    return Intl.message('Milk', name: 'allergyMilk', desc: '', args: []);
  }

  /// `Eggs`
  String get allergyEggs {
    return Intl.message('Eggs', name: 'allergyEggs', desc: '', args: []);
  }

  /// `Tree Nuts`
  String get allergyTreeNuts {
    return Intl.message(
      'Tree Nuts',
      name: 'allergyTreeNuts',
      desc: '',
      args: [],
    );
  }

  /// `Soy`
  String get allergySoy {
    return Intl.message('Soy', name: 'allergySoy', desc: '', args: []);
  }

  /// `Other`
  String get allergyOther {
    return Intl.message('Other', name: 'allergyOther', desc: '', args: []);
  }

  /// `Describe the allergy`
  String get otherAllergyHint {
    return Intl.message(
      'Describe the allergy',
      name: 'otherAllergyHint',
      desc: '',
      args: [],
    );
  }

  /// `Describe your other allergy to continue.`
  String get otherAllergyRequired {
    return Intl.message(
      'Describe your other allergy to continue.',
      name: 'otherAllergyRequired',
      desc: '',
      args: [],
    );
  }

  /// `Always verify food labels and ingredient information.`
  String get allergySafetyHint {
    return Intl.message(
      'Always verify food labels and ingredient information.',
      name: 'allergySafetyHint',
      desc: '',
      args: [],
    );
  }

  /// `Save Preferences`
  String get savePreferences {
    return Intl.message(
      'Save Preferences',
      name: 'savePreferences',
      desc: '',
      args: [],
    );
  }

  /// `Preferences saved.`
  String get preferencesSaved {
    return Intl.message(
      'Preferences saved.',
      name: 'preferencesSaved',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't save preferences. Please try again.`
  String get preferencesSaveError {
    return Intl.message(
      'Couldn\'t save preferences. Please try again.',
      name: 'preferencesSaveError',
      desc: '',
      args: [],
    );
  }

  /// `Snacks`
  String get snacksTab {
    return Intl.message('Snacks', name: 'snacksTab', desc: '', args: []);
  }

  /// `Meals`
  String get mealsTab {
    return Intl.message('Meals', name: 'mealsTab', desc: '', args: []);
  }

  /// `Ingredients`
  String get ingredientsTab {
    return Intl.message(
      'Ingredients',
      name: 'ingredientsTab',
      desc: '',
      args: [],
    );
  }

  /// `Search for a snack...`
  String get searchSnackHint {
    return Intl.message(
      'Search for a snack...',
      name: 'searchSnackHint',
      desc: '',
      args: [],
    );
  }

  /// `Search for a meal...`
  String get searchMealHint {
    return Intl.message(
      'Search for a meal...',
      name: 'searchMealHint',
      desc: '',
      args: [],
    );
  }

  /// `Search for an ingredient...`
  String get searchIngredientHint {
    return Intl.message(
      'Search for an ingredient...',
      name: 'searchIngredientHint',
      desc: '',
      args: [],
    );
  }

  /// `Mindful Swap Tip`
  String get mindfulSwapTip {
    return Intl.message(
      'Mindful Swap Tip',
      name: 'mindfulSwapTip',
      desc: '',
      args: [],
    );
  }

  /// `No alternatives match your search and preferences.`
  String get noAlternatives {
    return Intl.message(
      'No alternatives match your search and preferences.',
      name: 'noAlternatives',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load alternatives. Please try again.`
  String get alternativesLoadError {
    return Intl.message(
      'Couldn\'t load alternatives. Please try again.',
      name: 'alternativesLoadError',
      desc: '',
      args: [],
    );
  }

  /// `Edit dietary preferences`
  String get editPreferences {
    return Intl.message(
      'Edit dietary preferences',
      name: 'editPreferences',
      desc: '',
      args: [],
    );
  }

  /// `Recent Meals`
  String get recentMeals {
    return Intl.message(
      'Recent Meals',
      name: 'recentMeals',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get viewAll {
    return Intl.message('View All', name: 'viewAll', desc: '', args: []);
  }

  /// `Home`
  String get navHome {
    return Intl.message('Home', name: 'navHome', desc: '', args: []);
  }

  /// `AI Chat`
  String get navChat {
    return Intl.message('AI Chat', name: 'navChat', desc: '', args: []);
  }

  /// `History`
  String get navHistory {
    return Intl.message('History', name: 'navHistory', desc: '', args: []);
  }

  /// `Charts`
  String get navCharts {
    return Intl.message('Charts', name: 'navCharts', desc: '', args: []);
  }

  /// `AI Nutrition Chat`
  String get aiChatTitle {
    return Intl.message(
      'AI Nutrition Chat',
      name: 'aiChatTitle',
      desc: '',
      args: [],
    );
  }

  /// `Ask a nutrition question or ask about your analyzed meal.`
  String get aiChatWelcome {
    return Intl.message(
      'Ask a nutrition question or ask about your analyzed meal.',
      name: 'aiChatWelcome',
      desc: '',
      args: [],
    );
  }

  /// `Ask about nutrition or your meal...`
  String get aiChatInputHint {
    return Intl.message(
      'Ask about nutrition or your meal...',
      name: 'aiChatInputHint',
      desc: '',
      args: [],
    );
  }

  /// `AI is typing`
  String get aiChatTyping {
    return Intl.message(
      'AI is typing',
      name: 'aiChatTyping',
      desc: '',
      args: [],
    );
  }

  /// `Loading conversation`
  String get chatHistoryLoading {
    return Intl.message(
      'Loading conversation',
      name: 'chatHistoryLoading',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load this conversation.`
  String get chatHistoryLoadError {
    return Intl.message(
      'Couldn\'t load this conversation.',
      name: 'chatHistoryLoadError',
      desc: '',
      args: [],
    );
  }

  /// `Send message`
  String get sendMessage {
    return Intl.message(
      'Send message',
      name: 'sendMessage',
      desc: '',
      args: [],
    );
  }

  /// `Ask AI about this meal`
  String get askAiAboutMeal {
    return Intl.message(
      'Ask AI about this meal',
      name: 'askAiAboutMeal',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get navProfile {
    return Intl.message('Profile', name: 'navProfile', desc: '', args: []);
  }

  /// `Profile & Settings`
  String get profileSettingsTitle {
    return Intl.message(
      'Profile & Settings',
      name: 'profileSettingsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Personal Information`
  String get personalInformation {
    return Intl.message(
      'Personal Information',
      name: 'personalInformation',
      desc: '',
      args: [],
    );
  }

  /// `Health Goals`
  String get healthGoals {
    return Intl.message(
      'Health Goals',
      name: 'healthGoals',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Meal reminders`
  String get notificationMealReminders {
    return Intl.message(
      'Meal reminders',
      name: 'notificationMealReminders',
      desc: '',
      args: [],
    );
  }

  /// `Get reminders at your usual meal times.`
  String get notificationMealRemindersSubtitle {
    return Intl.message(
      'Get reminders at your usual meal times.',
      name: 'notificationMealRemindersSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Water reminders`
  String get notificationWaterReminders {
    return Intl.message(
      'Water reminders',
      name: 'notificationWaterReminders',
      desc: '',
      args: [],
    );
  }

  /// `Stay on track with regular hydration reminders.`
  String get notificationWaterRemindersSubtitle {
    return Intl.message(
      'Stay on track with regular hydration reminders.',
      name: 'notificationWaterRemindersSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Weekly summary`
  String get notificationWeeklySummary {
    return Intl.message(
      'Weekly summary',
      name: 'notificationWeeklySummary',
      desc: '',
      args: [],
    );
  }

  /// `Receive a weekly overview of your nutrition progress.`
  String get notificationWeeklySummarySubtitle {
    return Intl.message(
      'Receive a weekly overview of your nutrition progress.',
      name: 'notificationWeeklySummarySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `App Settings`
  String get appSettings {
    return Intl.message(
      'App Settings',
      name: 'appSettings',
      desc: '',
      args: [],
    );
  }

  /// `Help & Support`
  String get helpSupport {
    return Intl.message(
      'Help & Support',
      name: 'helpSupport',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't save profile. Please try again.`
  String get profileSaveError {
    return Intl.message(
      'Couldn\'t save profile. Please try again.',
      name: 'profileSaveError',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load profile. Please try again.`
  String get profileLoadError {
    return Intl.message(
      'Couldn\'t load profile. Please try again.',
      name: 'profileLoadError',
      desc: '',
      args: [],
    );
  }

  /// `Meal History`
  String get mealHistory {
    return Intl.message(
      'Meal History',
      name: 'mealHistory',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again.`
  String get somethingWentWrong {
    return Intl.message(
      'Something went wrong. Please try again.',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get tryAgain {
    return Intl.message('Try again', name: 'tryAgain', desc: '', args: []);
  }

  /// `No meals for this day`
  String get noMealsForThisDay {
    return Intl.message(
      'No meals for this day',
      name: 'noMealsForThisDay',
      desc: '',
      args: [],
    );
  }

  /// `Nutrition Charts`
  String get nutritionChartsTitle {
    return Intl.message(
      'Nutrition Charts',
      name: 'nutritionChartsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load nutrition charts.`
  String get failedToLoadNutritionCharts {
    return Intl.message(
      'Failed to load nutrition charts.',
      name: 'failedToLoadNutritionCharts',
      desc: '',
      args: [],
    );
  }

  /// `Total Calories`
  String get totalCalories {
    return Intl.message(
      'Total Calories',
      name: 'totalCalories',
      desc: '',
      args: [],
    );
  }

  /// `Macronutrients`
  String get macronutrients {
    return Intl.message(
      'Macronutrients',
      name: 'macronutrients',
      desc: '',
      args: [],
    );
  }

  /// `Week`
  String get weekPeriod {
    return Intl.message('Week', name: 'weekPeriod', desc: '', args: []);
  }

  /// `Month`
  String get monthPeriod {
    return Intl.message('Month', name: 'monthPeriod', desc: '', args: []);
  }

  /// `Mon`
  String get chartMondayShort {
    return Intl.message('Mon', name: 'chartMondayShort', desc: '', args: []);
  }

  /// `Tue`
  String get chartTuesdayShort {
    return Intl.message('Tue', name: 'chartTuesdayShort', desc: '', args: []);
  }

  /// `Wed`
  String get chartWednesdayShort {
    return Intl.message('Wed', name: 'chartWednesdayShort', desc: '', args: []);
  }

  /// `Thu`
  String get chartThursdayShort {
    return Intl.message('Thu', name: 'chartThursdayShort', desc: '', args: []);
  }

  /// `Fri`
  String get chartFridayShort {
    return Intl.message('Fri', name: 'chartFridayShort', desc: '', args: []);
  }

  /// `Sat`
  String get chartSaturdayShort {
    return Intl.message('Sat', name: 'chartSaturdayShort', desc: '', args: []);
  }

  /// `Sun`
  String get chartSundayShort {
    return Intl.message('Sun', name: 'chartSundayShort', desc: '', args: []);
  }

  /// `W1`
  String get chartWeekOne {
    return Intl.message('W1', name: 'chartWeekOne', desc: '', args: []);
  }

  /// `W2`
  String get chartWeekTwo {
    return Intl.message('W2', name: 'chartWeekTwo', desc: '', args: []);
  }

  /// `W3`
  String get chartWeekThree {
    return Intl.message('W3', name: 'chartWeekThree', desc: '', args: []);
  }

  /// `W4`
  String get chartWeekFour {
    return Intl.message('W4', name: 'chartWeekFour', desc: '', args: []);
  }

  /// `W5`
  String get chartWeekFive {
    return Intl.message('W5', name: 'chartWeekFive', desc: '', args: []);
  }

  /// `Today`
  String get today {
    return Intl.message('Today', name: 'today', desc: '', args: []);
  }

  /// `{count}d`
  String daysAgo(int count) {
    return Intl.message('${count}d', name: 'daysAgo', desc: '', args: [count]);
  }

  /// `No meals added yet`
  String get noMealsAdded {
    return Intl.message(
      'No meals added yet',
      name: 'noMealsAdded',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong.`
  String get homeLoadError {
    return Intl.message(
      'Something went wrong.',
      name: 'homeLoadError',
      desc: '',
      args: [],
    );
  }

  /// `Please log in to view your meal history.`
  String get mealHistoryLoginRequired {
    return Intl.message(
      'Please log in to view your meal history.',
      name: 'mealHistoryLoginRequired',
      desc: '',
      args: [],
    );
  }

  /// `Step 1 of 2`
  String get setupStepOneOfTwo {
    return Intl.message(
      'Step 1 of 2',
      name: 'setupStepOneOfTwo',
      desc: '',
      args: [],
    );
  }

  /// `Step 2 of 2`
  String get setupStepTwoOfTwo {
    return Intl.message(
      'Step 2 of 2',
      name: 'setupStepTwoOfTwo',
      desc: '',
      args: [],
    );
  }

  /// `Save & Continue`
  String get dietarySetupContinue {
    return Intl.message(
      'Save & Continue',
      name: 'dietarySetupContinue',
      desc: '',
      args: [],
    );
  }

  /// `Set Your Daily Goal`
  String get dailyCalorieGoalTitle {
    return Intl.message(
      'Set Your Daily Goal',
      name: 'dailyCalorieGoalTitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose a daily calorie target that works for you.`
  String get dailyCalorieGoalSubtitle {
    return Intl.message(
      'Choose a daily calorie target that works for you.',
      name: 'dailyCalorieGoalSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Daily Calorie Target`
  String get dailyCalorieTarget {
    return Intl.message(
      'Daily Calorie Target',
      name: 'dailyCalorieTarget',
      desc: '',
      args: [],
    );
  }

  /// `kcal / day`
  String get kcalPerDay {
    return Intl.message('kcal / day', name: 'kcalPerDay', desc: '', args: []);
  }

  /// `Quick select`
  String get quickSelect {
    return Intl.message(
      'Quick select',
      name: 'quickSelect',
      desc: '',
      args: [],
    );
  }

  /// `Your calorie goal is a helpful guide. You can change it anytime in your profile settings.`
  String get calorieGoalInfo {
    return Intl.message(
      'Your calorie goal is a helpful guide. You can change it anytime in your profile settings.',
      name: 'calorieGoalInfo',
      desc: '',
      args: [],
    );
  }

  /// `Save & Continue`
  String get saveAndContinue {
    return Intl.message(
      'Save & Continue',
      name: 'saveAndContinue',
      desc: '',
      args: [],
    );
  }

  /// `Skip for now`
  String get skipForNow {
    return Intl.message('Skip for now', name: 'skipForNow', desc: '', args: []);
  }

  /// `Couldn't save your daily goal. Please try again.`
  String get calorieGoalSaveError {
    return Intl.message(
      'Couldn\'t save your daily goal. Please try again.',
      name: 'calorieGoalSaveError',
      desc: '',
      args: [],
    );
  }

  /// `Calorie Goal`
  String get calorieGoal {
    return Intl.message(
      'Calorie Goal',
      name: 'calorieGoal',
      desc: '',
      args: [],
    );
  }

  /// `Daily calorie goal saved.`
  String get calorieGoalSaved {
    return Intl.message(
      'Daily calorie goal saved.',
      name: 'calorieGoalSaved',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load your daily calorie goal. Please try again.`
  String get calorieGoalLoadError {
    return Intl.message(
      'Couldn\'t load your daily calorie goal. Please try again.',
      name: 'calorieGoalLoadError',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
