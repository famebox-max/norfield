import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Norfield'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to Norfield'**
  String get loginTitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get email;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get invalidEmail;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterPassword;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get pleaseWait;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log in to my account'**
  String get loginButton;

  /// No description provided for @createAccountLink.
  ///
  /// In en, this message translates to:
  /// **'Create a free account'**
  String get createAccountLink;

  /// No description provided for @noConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection. Please try again.'**
  String get noConnection;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created. Please log in.'**
  String get accountCreated;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phone;

  /// No description provided for @phoneError.
  ///
  /// In en, this message translates to:
  /// **'Enter 9 digits'**
  String get phoneError;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @cropCategory.
  ///
  /// In en, this message translates to:
  /// **'Primary crop category'**
  String get cropCategory;

  /// No description provided for @passwordRule.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, one number, and one special character.'**
  String get passwordRule;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Terms of Service and Privacy Policy'**
  String get terms;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create my account'**
  String get createAccount;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @roleFarmer.
  ///
  /// In en, this message translates to:
  /// **'I am a farmer'**
  String get roleFarmer;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @emailShort.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailShort;

  /// No description provided for @phoneShort.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneShort;

  /// No description provided for @roleBuyer.
  ///
  /// In en, this message translates to:
  /// **'I am a buyer'**
  String get roleBuyer;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Norfield'**
  String get brand;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and password to open your portal.'**
  String get loginSubtitle;

  /// No description provided for @portalsInfo.
  ///
  /// In en, this message translates to:
  /// **'One login, three portals: Farmer, Buyer, Admin. You are taken to the right one automatically.'**
  String get portalsInfo;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @newHere.
  ///
  /// In en, this message translates to:
  /// **'New to Norfield?'**
  String get newHere;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountTitle;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @farmer.
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get farmer;

  /// No description provided for @buyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get buyer;

  /// No description provided for @farmerText.
  ///
  /// In en, this message translates to:
  /// **'List verified produce, manage farms, and receive harvest forecasts.'**
  String get farmerText;

  /// No description provided for @buyerText.
  ///
  /// In en, this message translates to:
  /// **'Browse verified listings, register pre-order alerts, and contact farmers directly.'**
  String get buyerText;

  /// No description provided for @stepRole.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 3 — Role'**
  String get stepRole;

  /// No description provided for @stepDetails.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 3 — Details'**
  String get stepDetails;

  /// No description provided for @stepConfirm.
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 3 — Confirm'**
  String get stepConfirm;

  /// No description provided for @roleQuestion.
  ///
  /// In en, this message translates to:
  /// **'How will you use Norfield?'**
  String get roleQuestion;

  /// No description provided for @yourDetails.
  ///
  /// In en, this message translates to:
  /// **'Your details'**
  String get yourDetails;

  /// No description provided for @confirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your account'**
  String get confirmTitle;

  /// No description provided for @roleIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose your account type. You can browse verified produce as a buyer or list your farm harvests as a farmer.'**
  String get roleIntro;

  /// No description provided for @detailsIntro.
  ///
  /// In en, this message translates to:
  /// **'All fields are required to create your Norfield account.'**
  String get detailsIntro;

  /// No description provided for @confirmIntro.
  ///
  /// In en, this message translates to:
  /// **'Check your details before creating your account.'**
  String get confirmIntro;

  /// No description provided for @phoneHelp.
  ///
  /// In en, this message translates to:
  /// **'Used for harvest alerts and buyer contact. Enter 9 digits after +237.'**
  String get phoneHelp;

  /// No description provided for @createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createPassword;

  /// No description provided for @reenterPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get reenterPassword;

  /// No description provided for @regionCrop.
  ///
  /// In en, this message translates to:
  /// **'Farm region & crop'**
  String get regionCrop;

  /// No description provided for @continueDetails.
  ///
  /// In en, this message translates to:
  /// **'Continue to details'**
  String get continueDetails;

  /// No description provided for @reviewDetails.
  ///
  /// In en, this message translates to:
  /// **'Review details'**
  String get reviewDetails;

  /// No description provided for @registeringAs.
  ///
  /// In en, this message translates to:
  /// **'Registering as: {role}'**
  String registeringAs(String role);

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @brandName.
  ///
  /// In en, this message translates to:
  /// **'Norfield'**
  String get brandName;

  /// No description provided for @recordSaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Record a sale'**
  String get recordSaleTitle;

  /// No description provided for @backToMyListings.
  ///
  /// In en, this message translates to:
  /// **'Back to My Listings'**
  String get backToMyListings;

  /// No description provided for @activeListing.
  ///
  /// In en, this message translates to:
  /// **'Active listing'**
  String get activeListing;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @listingSummary.
  ///
  /// In en, this message translates to:
  /// **'{remaining} kg remaining · {price} XAF/kg'**
  String listingSummary(int remaining, int price);

  /// No description provided for @acceptedBuyer.
  ///
  /// In en, this message translates to:
  /// **'Accepted buyer'**
  String get acceptedBuyer;

  /// No description provided for @acceptedBuyerHint.
  ///
  /// In en, this message translates to:
  /// **'Only buyers with an accepted contact request are listed.'**
  String get acceptedBuyerHint;

  /// No description provided for @buyerOption.
  ///
  /// In en, this message translates to:
  /// **'{name} · {organisation}'**
  String buyerOption(String name, String organisation);

  /// No description provided for @quantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity (kg)'**
  String get quantityLabel;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount (XAF)'**
  String get amountLabel;

  /// No description provided for @scoresTitle.
  ///
  /// In en, this message translates to:
  /// **'Scores saved with this sale'**
  String get scoresTitle;

  /// No description provided for @scoresBody.
  ///
  /// In en, this message translates to:
  /// **'Quality {quality}/100 and Trust {trust}/5.0 are attached automatically when completed.'**
  String scoresBody(int quality, String trust);

  /// No description provided for @markCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get markCompleted;

  /// No description provided for @savePending.
  ///
  /// In en, this message translates to:
  /// **'Save as pending'**
  String get savePending;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @saleCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Sale marked as completed'**
  String get saleCompletedTitle;

  /// No description provided for @saleCompletedBody.
  ///
  /// In en, this message translates to:
  /// **'{quantity} kg sold to {buyer} for {amount} XAF.'**
  String saleCompletedBody(int quantity, String buyer, String amount);

  /// No description provided for @salePendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Sale saved as pending'**
  String get salePendingTitle;

  /// No description provided for @salePendingBody.
  ///
  /// In en, this message translates to:
  /// **'Pending sale with {buyer} saved. Mark it completed once handed over.'**
  String salePendingBody(String buyer);

  /// No description provided for @recordDelivery.
  ///
  /// In en, this message translates to:
  /// **'Record delivery'**
  String get recordDelivery;

  /// No description provided for @backToListings.
  ///
  /// In en, this message translates to:
  /// **'Back to listings'**
  String get backToListings;

  /// No description provided for @errorQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number of kg above 0.'**
  String get errorQuantity;

  /// No description provided for @errorQuantityTooHigh.
  ///
  /// In en, this message translates to:
  /// **'Only {remaining} kg remain.'**
  String errorQuantityTooHigh(int remaining);

  /// No description provided for @errorAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount above 0 XAF.'**
  String get errorAmount;

  /// No description provided for @notBuiltYet.
  ///
  /// In en, this message translates to:
  /// **'{feature} is not built yet'**
  String notBuiltYet(String feature);

  /// No description provided for @backToRecordSale.
  ///
  /// In en, this message translates to:
  /// **'Back to Record Sale'**
  String get backToRecordSale;

  /// No description provided for @completedSale.
  ///
  /// In en, this message translates to:
  /// **'Completed sale'**
  String get completedSale;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @saleSummary.
  ///
  /// In en, this message translates to:
  /// **'{crop} · {quantity} kg'**
  String saleSummary(String crop, int quantity);

  /// No description provided for @saleDetails.
  ///
  /// In en, this message translates to:
  /// **'Buyer: {buyer} · {amount} XAF · {date}'**
  String saleDetails(String buyer, String amount, String date);

  /// No description provided for @expectedDate.
  ///
  /// In en, this message translates to:
  /// **'Expected delivery date'**
  String get expectedDate;

  /// No description provided for @wasDelivered.
  ///
  /// In en, this message translates to:
  /// **'Was it delivered?'**
  String get wasDelivered;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @notDelivered.
  ///
  /// In en, this message translates to:
  /// **'Not delivered'**
  String get notDelivered;

  /// No description provided for @deliveredOn.
  ///
  /// In en, this message translates to:
  /// **'Delivered on'**
  String get deliveredOn;

  /// No description provided for @calculatedStatus.
  ///
  /// In en, this message translates to:
  /// **'Calculated status'**
  String get calculatedStatus;

  /// No description provided for @onTime.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get onTime;

  /// No description provided for @lateBy.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Late by 1 day} other{Late by {days} days}}'**
  String lateBy(int days);

  /// No description provided for @saveDelivery.
  ///
  /// In en, this message translates to:
  /// **'Save delivery record'**
  String get saveDelivery;

  /// No description provided for @deliverySavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery record saved'**
  String get deliverySavedTitle;

  /// No description provided for @deliverySavedBody.
  ///
  /// In en, this message translates to:
  /// **'Recorded as \"{status}\". Your trust score delivery factor has been updated.'**
  String deliverySavedBody(String status);

  /// No description provided for @backToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Back to dashboard'**
  String get backToDashboard;

  /// No description provided for @errorDeliveredBeforeSale.
  ///
  /// In en, this message translates to:
  /// **'Delivery cannot be before the sale date.'**
  String get errorDeliveredBeforeSale;

  /// No description provided for @errorDeliveredInFuture.
  ///
  /// In en, this message translates to:
  /// **'Delivery date cannot be in the future.'**
  String get errorDeliveredInFuture;

  /// No description provided for @rateTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate seller'**
  String get rateTitle;

  /// No description provided for @backToNotifications.
  ///
  /// In en, this message translates to:
  /// **'Back to Notifications'**
  String get backToNotifications;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @rateSummary.
  ///
  /// In en, this message translates to:
  /// **'{crop} · {quantity} kg · {amount} XAF'**
  String rateSummary(String crop, int quantity, String amount);

  /// No description provided for @completedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed {date}'**
  String completedOn(String date);

  /// No description provided for @rateQuestion.
  ///
  /// In en, this message translates to:
  /// **'How was your experience with {name}?'**
  String rateQuestion(String name);

  /// No description provided for @starCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}'**
  String starCount(int count);

  /// No description provided for @ratingPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get ratingPoor;

  /// No description provided for @ratingFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get ratingFair;

  /// No description provided for @ratingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get ratingGood;

  /// No description provided for @ratingVeryGood.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get ratingVeryGood;

  /// No description provided for @ratingExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get ratingExcellent;

  /// No description provided for @ratingValue.
  ///
  /// In en, this message translates to:
  /// **'{stars} / 5 · {word}'**
  String ratingValue(int stars, String word);

  /// No description provided for @commentLabel.
  ///
  /// In en, this message translates to:
  /// **'Comment (optional)'**
  String get commentLabel;

  /// No description provided for @commentHint.
  ///
  /// In en, this message translates to:
  /// **'Share feedback on produce freshness, packaging, or handoff...'**
  String get commentHint;

  /// No description provided for @trustNote.
  ///
  /// In en, this message translates to:
  /// **'Your rating directly updates the farmer\'s public trust score.'**
  String get trustNote;

  /// No description provided for @sendRating.
  ///
  /// In en, this message translates to:
  /// **'Send rating'**
  String get sendRating;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @ratingThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for rating'**
  String get ratingThanks;

  /// No description provided for @ratingSentBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You rated this sale 1 star.} other{You rated this sale {count} stars.}} {name}\'s trust score has been updated.'**
  String ratingSentBody(int count, String name);

  /// No description provided for @backToMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Back to marketplace'**
  String get backToMarketplace;

  /// No description provided for @marketplace.
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get marketplace;

  /// No description provided for @listingTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing detail'**
  String get listingTitle;

  /// No description provided for @listingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get listingBack;

  /// No description provided for @listingSetAlert.
  ///
  /// In en, this message translates to:
  /// **'Set price or harvest alert'**
  String get listingSetAlert;

  /// No description provided for @listingProfile.
  ///
  /// In en, this message translates to:
  /// **'Farmer profile'**
  String get listingProfile;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navMyFarms.
  ///
  /// In en, this message translates to:
  /// **'My farms'**
  String get navMyFarms;

  /// No description provided for @navMyListings.
  ///
  /// In en, this message translates to:
  /// **'My listings'**
  String get navMyListings;

  /// No description provided for @navForecasts.
  ///
  /// In en, this message translates to:
  /// **'Forecasts'**
  String get navForecasts;

  /// No description provided for @navTrustScore.
  ///
  /// In en, this message translates to:
  /// **'Trust score'**
  String get navTrustScore;

  /// No description provided for @stateLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get stateLoading;

  /// No description provided for @stateEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get stateEmpty;

  /// No description provided for @stateError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get stateError;

  /// No description provided for @stateOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get stateOffline;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @listingHeading.
  ///
  /// In en, this message translates to:
  /// **'{crop} · {kg} kg'**
  String listingHeading(String crop, int kg);

  /// No description provided for @listingListed.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Listed 1 day ago} other{Listed {days} days ago}}'**
  String listingListed(int days);

  /// No description provided for @listingQualityPill.
  ///
  /// In en, this message translates to:
  /// **'Quality {score}'**
  String listingQualityPill(int score);

  /// No description provided for @listingTrustPill.
  ///
  /// In en, this message translates to:
  /// **'Trust {trust}'**
  String listingTrustPill(String trust);

  /// No description provided for @listingForecastPill.
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get listingForecastPill;

  /// No description provided for @listingFarmVerified.
  ///
  /// In en, this message translates to:
  /// **'Farm verified'**
  String get listingFarmVerified;

  /// No description provided for @listingPrice.
  ///
  /// In en, this message translates to:
  /// **'{price} XAF / kg'**
  String listingPrice(String price);

  /// No description provided for @listingStock.
  ///
  /// In en, this message translates to:
  /// **'{kg} kg available · Min. order {min} kg'**
  String listingStock(int kg, int min);

  /// No description provided for @listingInStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get listingInStock;

  /// No description provided for @listingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo of {crop}'**
  String listingPhoto(String crop);

  /// No description provided for @listingQualityTitle.
  ///
  /// In en, this message translates to:
  /// **'Farm quality score'**
  String get listingQualityTitle;

  /// No description provided for @listingOutOf.
  ///
  /// In en, this message translates to:
  /// **'{score} out of 100'**
  String listingOutOf(int score);

  /// No description provided for @listingUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated {minutes} minutes ago'**
  String listingUpdated(int minutes);

  /// No description provided for @listingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get listingGood;

  /// No description provided for @listingFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get listingFair;

  /// No description provided for @listingSoil.
  ///
  /// In en, this message translates to:
  /// **'Soil moisture'**
  String get listingSoil;

  /// No description provided for @listingTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get listingTemperature;

  /// No description provided for @listingHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get listingHumidity;

  /// No description provided for @listingSunlight.
  ///
  /// In en, this message translates to:
  /// **'Sunlight'**
  String get listingSunlight;

  /// No description provided for @listingTrend.
  ///
  /// In en, this message translates to:
  /// **'14-day quality trend'**
  String get listingTrend;

  /// No description provided for @listingQualitySource.
  ///
  /// In en, this message translates to:
  /// **'Computed from verified farm condition logs.'**
  String get listingQualitySource;

  /// No description provided for @listingForecastTitle.
  ///
  /// In en, this message translates to:
  /// **'Harvest forecast'**
  String get listingForecastTitle;

  /// No description provided for @listingWindow.
  ///
  /// In en, this message translates to:
  /// **'Predicted harvest window'**
  String get listingWindow;

  /// No description provided for @listingConfidence.
  ///
  /// In en, this message translates to:
  /// **'{percent}% confidence'**
  String listingConfidence(int percent);

  /// No description provided for @listingDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'Days left'**
  String get listingDaysLeft;

  /// No description provided for @listingDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String listingDays(int days);

  /// No description provided for @listingDataPoints.
  ///
  /// In en, this message translates to:
  /// **'Data points'**
  String get listingDataPoints;

  /// No description provided for @listingLogs.
  ///
  /// In en, this message translates to:
  /// **'{count} logs'**
  String listingLogs(int count);

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Harvest alerts, pre-order matches, and platform updates.'**
  String get notificationsSubtitle;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get filterUnread;

  /// No description provided for @filterHarvest.
  ///
  /// In en, this message translates to:
  /// **'Harvest alerts'**
  String get filterHarvest;

  /// No description provided for @filterSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get filterSystem;

  /// No description provided for @filterCount.
  ///
  /// In en, this message translates to:
  /// **'{label} ({count})'**
  String filterCount(String label, int count);

  /// No description provided for @listingAlerted.
  ///
  /// In en, this message translates to:
  /// **'Alerted'**
  String get listingAlerted;

  /// No description provided for @listingBuyers.
  ///
  /// In en, this message translates to:
  /// **'{count} buyers'**
  String listingBuyers(int count);

  /// No description provided for @listingGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated after {days} days of farm data.'**
  String listingGenerated(int days);

  /// No description provided for @listingAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About the farmer'**
  String get listingAboutTitle;

  /// No description provided for @listingMember.
  ///
  /// In en, this message translates to:
  /// **'{town}, {region} · Member since {date}'**
  String listingMember(String town, String region, String date);

  /// No description provided for @listingSales.
  ///
  /// In en, this message translates to:
  /// **'{count} sales'**
  String listingSales(int count);

  /// No description provided for @listingCompletion.
  ///
  /// In en, this message translates to:
  /// **'Order completion (40%)'**
  String get listingCompletion;

  /// No description provided for @listingOnTime.
  ///
  /// In en, this message translates to:
  /// **'On-time delivery (30%)'**
  String get listingOnTime;

  /// No description provided for @listingRatings.
  ///
  /// In en, this message translates to:
  /// **'Buyer ratings (20%)'**
  String get listingRatings;

  /// No description provided for @listingProfileComplete.
  ///
  /// In en, this message translates to:
  /// **'Profile completeness (10%)'**
  String get listingProfileComplete;

  /// No description provided for @listingContact.
  ///
  /// In en, this message translates to:
  /// **'Contact farmer'**
  String get listingContact;

  /// No description provided for @listingPreOrderAlert.
  ///
  /// In en, this message translates to:
  /// **'Register pre-order alert'**
  String get listingPreOrderAlert;

  /// No description provided for @listingRequestType.
  ///
  /// In en, this message translates to:
  /// **'Request type'**
  String get listingRequestType;

  /// No description provided for @listingEnquiry.
  ///
  /// In en, this message translates to:
  /// **'General enquiry'**
  String get listingEnquiry;

  /// No description provided for @listingPreOrder.
  ///
  /// In en, this message translates to:
  /// **'Pre-order reservation'**
  String get listingPreOrder;

  /// No description provided for @listingMessage.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get listingMessage;

  /// No description provided for @listingMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about delivery, packaging, or volume...'**
  String get listingMessageHint;

  /// No description provided for @listingSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get listingSend;

  /// No description provided for @listingSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Request sent to {farmer}'**
  String listingSentTitle(String farmer);

  /// No description provided for @listingSentBody.
  ///
  /// In en, this message translates to:
  /// **'The farmer\'s phone number will appear here once they accept your request.'**
  String get listingSentBody;

  /// No description provided for @marketSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse quality-verified produce directly from local farms.'**
  String get marketSubtitle;

  /// No description provided for @marketSearch.
  ///
  /// In en, this message translates to:
  /// **'Search crop, region, or farmer...'**
  String get marketSearch;

  /// No description provided for @marketAll.
  ///
  /// In en, this message translates to:
  /// **'All produce'**
  String get marketAll;

  /// No description provided for @marketVegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get marketVegetables;

  /// No description provided for @marketRoots.
  ///
  /// In en, this message translates to:
  /// **'Roots & Tubers'**
  String get marketRoots;

  /// No description provided for @marketFruits.
  ///
  /// In en, this message translates to:
  /// **'Fruits'**
  String get marketFruits;

  /// No description provided for @marketQuality80.
  ///
  /// In en, this message translates to:
  /// **'Quality 80+'**
  String get marketQuality80;

  /// No description provided for @marketForecastReady.
  ///
  /// In en, this message translates to:
  /// **'Forecast ready'**
  String get marketForecastReady;

  /// No description provided for @marketCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 listing found} other{{count} listings found}}'**
  String marketCount(int count);

  /// No description provided for @marketSortQuality.
  ///
  /// In en, this message translates to:
  /// **'Sort: Quality score'**
  String get marketSortQuality;

  /// No description provided for @marketSortTrust.
  ///
  /// In en, this message translates to:
  /// **'Sort: Trust score'**
  String get marketSortTrust;

  /// No description provided for @marketSortPrice.
  ///
  /// In en, this message translates to:
  /// **'Sort: Lowest price'**
  String get marketSortPrice;

  /// No description provided for @marketHarvest.
  ///
  /// In en, this message translates to:
  /// **'Harvest: {window} · {percent}% conf.'**
  String marketHarvest(String window, int percent);

  /// No description provided for @marketSetAlert.
  ///
  /// In en, this message translates to:
  /// **'Set alert'**
  String get marketSetAlert;

  /// No description provided for @marketView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get marketView;

  /// No description provided for @marketEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No listings match your filters'**
  String get marketEmptyTitle;

  /// No description provided for @marketEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Try clearing your search or choosing another category.'**
  String get marketEmptyHint;

  /// No description provided for @marketClear.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get marketClear;

  /// No description provided for @marketNavAlerts.
  ///
  /// In en, this message translates to:
  /// **'My alerts'**
  String get marketNavAlerts;

  /// No description provided for @marketNavNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get marketNavNotifications;

  /// No description provided for @myAlerts.
  ///
  /// In en, this message translates to:
  /// **'My alerts'**
  String get myAlerts;

  /// No description provided for @accountMenu.
  ///
  /// In en, this message translates to:
  /// **'Account menu'**
  String get accountMenu;

  /// No description provided for @welcomePage.
  ///
  /// In en, this message translates to:
  /// **'Welcome page'**
  String get welcomePage;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @emptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get emptyTitle;

  /// No description provided for @emptyHint.
  ///
  /// In en, this message translates to:
  /// **'Set a harvest alert and matches will appear here.'**
  String get emptyHint;

  /// No description provided for @emptyFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this filter'**
  String get emptyFilterTitle;

  /// No description provided for @emptyFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Choose All to see your other notifications.'**
  String get emptyFilterHint;

  /// No description provided for @alertsTitle.
  ///
  /// In en, this message translates to:
  /// **'My alerts'**
  String get alertsTitle;

  /// No description provided for @alertsNewAlert.
  ///
  /// In en, this message translates to:
  /// **'New alert'**
  String get alertsNewAlert;

  /// No description provided for @alertsFormTitle.
  ///
  /// In en, this message translates to:
  /// **'New harvest alert'**
  String get alertsFormTitle;

  /// No description provided for @alertsCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop or category'**
  String get alertsCrop;

  /// No description provided for @alertsAnyCrop.
  ///
  /// In en, this message translates to:
  /// **'Any crop'**
  String get alertsAnyCrop;

  /// No description provided for @alertsCategory.
  ///
  /// In en, this message translates to:
  /// **'Category: {name}'**
  String alertsCategory(String name);

  /// No description provided for @alertsRegion.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get alertsRegion;

  /// No description provided for @alertsAnyRegion.
  ///
  /// In en, this message translates to:
  /// **'Any region'**
  String get alertsAnyRegion;

  /// No description provided for @alertsQualityLabel.
  ///
  /// In en, this message translates to:
  /// **'Min quality (0–100)'**
  String get alertsQualityLabel;

  /// No description provided for @alertsQualityError.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 0 to 100, or leave it blank.'**
  String get alertsQualityError;

  /// No description provided for @alertsTrustLabel.
  ///
  /// In en, this message translates to:
  /// **'Min trust score'**
  String get alertsTrustLabel;

  /// No description provided for @alertsAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get alertsAny;

  /// No description provided for @alertsQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum quantity (kg, optional)'**
  String get alertsQuantityLabel;

  /// No description provided for @alertsQuantityError.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 or more, or leave it blank.'**
  String get alertsQuantityError;

  /// No description provided for @alertsSave.
  ///
  /// In en, this message translates to:
  /// **'Save alert'**
  String get alertsSave;

  /// No description provided for @alertsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get alertsCancel;

  /// No description provided for @alertsAnyQuality.
  ///
  /// In en, this message translates to:
  /// **'Any quality'**
  String get alertsAnyQuality;

  /// No description provided for @alertsRegisteredToday.
  ///
  /// In en, this message translates to:
  /// **'Registered today · No forecast yet'**
  String get alertsRegisteredToday;

  /// No description provided for @alertsSaved.
  ///
  /// In en, this message translates to:
  /// **'Alert saved.'**
  String get alertsSaved;

  /// No description provided for @alertsEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit harvest alert'**
  String get alertsEditTitle;

  /// No description provided for @alertsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get alertsEdit;

  /// No description provided for @alertsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get alertsRemove;

  /// No description provided for @alertsReactivate.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get alertsReactivate;

  /// No description provided for @alertsAreYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get alertsAreYouSure;

  /// No description provided for @alertsPausedToday.
  ///
  /// In en, this message translates to:
  /// **'Paused today'**
  String get alertsPausedToday;

  /// No description provided for @alertsFarmerTrust.
  ///
  /// In en, this message translates to:
  /// **'Farmer trust score: {trust}'**
  String alertsFarmerTrust(String trust);

  /// No description provided for @alertsViewListing.
  ///
  /// In en, this message translates to:
  /// **'View listing'**
  String get alertsViewListing;

  /// No description provided for @alertsListingGone.
  ///
  /// In en, this message translates to:
  /// **'This listing is no longer available.'**
  String get alertsListingGone;

  /// No description provided for @alertsTotal.
  ///
  /// In en, this message translates to:
  /// **'Total set'**
  String get alertsTotal;

  /// No description provided for @alertsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get notified when matching harvests are forecast.'**
  String get alertsSubtitle;

  /// No description provided for @alertsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'You have no alerts yet.'**
  String get alertsEmptyTitle;

  /// No description provided for @alertsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Set an alert to hear about harvests before they reach the market.'**
  String get alertsEmptyHint;

  /// No description provided for @alertsTriggered.
  ///
  /// In en, this message translates to:
  /// **'Triggered'**
  String get alertsTriggered;

  /// No description provided for @alertsWatching.
  ///
  /// In en, this message translates to:
  /// **'Watching'**
  String get alertsWatching;

  /// No description provided for @alertsInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get alertsInactive;

  /// No description provided for @alertsMinQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality {score}+'**
  String alertsMinQuality(int score);

  /// No description provided for @alertsMinTrust.
  ///
  /// In en, this message translates to:
  /// **'Trust {score}+'**
  String alertsMinTrust(String score);

  /// No description provided for @alertsAnyTrust.
  ///
  /// In en, this message translates to:
  /// **'Any trust'**
  String get alertsAnyTrust;

  /// No description provided for @alertsMinQuantity.
  ///
  /// In en, this message translates to:
  /// **'{kg}+ kg'**
  String alertsMinQuantity(int kg);

  /// No description provided for @alertsAnyQuantity.
  ///
  /// In en, this message translates to:
  /// **'Any quantity'**
  String get alertsAnyQuantity;

  /// No description provided for @alertsForecast.
  ///
  /// In en, this message translates to:
  /// **'Harvest forecast available · {window}'**
  String alertsForecast(String window);

  /// No description provided for @alertsMatch.
  ///
  /// In en, this message translates to:
  /// **'{farmer} · {town} · Quality {quality} · {confidence}% conf.'**
  String alertsMatch(String farmer, String town, int quality, int confidence);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
