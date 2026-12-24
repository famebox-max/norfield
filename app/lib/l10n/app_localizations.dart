import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'FarmLink Intelligence'**
  String get appTitle;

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
