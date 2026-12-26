// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FarmLink Intelligence';

  @override
  String get loginTitle => 'Log in to Norfield';

  @override
  String get email => 'Email address';

  @override
  String get invalidEmail => 'Enter a valid email';

  @override
  String get password => 'Password';

  @override
  String get enterPassword => 'Enter your password';

  @override
  String get pleaseWait => 'Please wait...';

  @override
  String get loginButton => 'Log in to my account';

  @override
  String get createAccountLink => 'Create a free account';

  @override
  String get noConnection => 'No connection. Please try again.';

  @override
  String get required => 'Required';

  @override
  String get accountCreated => 'Account created. Please log in.';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get phone => 'Phone number';

  @override
  String get phoneError => 'Enter 9 digits';

  @override
  String get region => 'Region';

  @override
  String get cropCategory => 'Primary crop category';

  @override
  String get passwordRule =>
      'At least 8 characters, one number, and one special character.';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get terms => 'I agree to the Terms of Service and Privacy Policy';

  @override
  String get createAccount => 'Create my account';

  @override
  String get back => 'Back';

  @override
  String get roleFarmer => 'I am a farmer';

  @override
  String get role => 'Role';

  @override
  String get name => 'Name';

  @override
  String get emailShort => 'Email';

  @override
  String get phoneShort => 'Phone';

  @override
  String get roleBuyer => 'I am a buyer';

  @override
  String get brand => 'Norfield';

  @override
  String get loginSubtitle =>
      'Enter your email and password to open your portal.';

  @override
  String get portalsInfo =>
      'One login, three portals: Farmer, Buyer, Admin. You are taken to the right one automatically.';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get newHere => 'New to Norfield?';

  @override
  String get createAccountTitle => 'Create account';

  @override
  String get logIn => 'Log in';

  @override
  String get farmer => 'Farmer';

  @override
  String get buyer => 'Buyer';

  @override
  String get farmerText =>
      'List verified produce, manage farms, and receive harvest forecasts.';

  @override
  String get buyerText =>
      'Browse verified listings, register pre-order alerts, and contact farmers directly.';

  @override
  String get stepRole => 'Step 1 of 3 — Role';

  @override
  String get stepDetails => 'Step 2 of 3 — Details';

  @override
  String get stepConfirm => 'Step 3 of 3 — Confirm';

  @override
  String get roleQuestion => 'How will you use Norfield?';

  @override
  String get yourDetails => 'Your details';

  @override
  String get confirmTitle => 'Confirm your account';

  @override
  String get roleIntro =>
      'Choose your account type. You can browse verified produce as a buyer or list your farm harvests as a farmer.';

  @override
  String get detailsIntro =>
      'All fields are required to create your Norfield account.';

  @override
  String get confirmIntro => 'Check your details before creating your account.';

  @override
  String get phoneHelp =>
      'Used for harvest alerts and buyer contact. Enter 9 digits after +237.';

  @override
  String get createPassword => 'Create a password';

  @override
  String get reenterPassword => 'Re-enter your password';

  @override
  String get regionCrop => 'Farm region & crop';

  @override
  String get continueDetails => 'Continue to details';

  @override
  String get reviewDetails => 'Review details';

  @override
  String registeringAs(String role) {
    return 'Registering as: $role';
  }

  @override
  String get haveAccount => 'Already have an account?';
}
