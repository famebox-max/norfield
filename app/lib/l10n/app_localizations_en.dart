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
  String get brandName => 'Norfield';

  @override
  String get recordSaleTitle => 'Record a sale';

  @override
  String get backToMyListings => 'Back to My Listings';

  @override
  String get activeListing => 'Active listing';

  @override
  String get statusActive => 'Active';

  @override
  String listingSummary(int remaining, int price) {
    return '$remaining kg remaining · $price XAF/kg';
  }

  @override
  String get acceptedBuyer => 'Accepted buyer';

  @override
  String get acceptedBuyerHint =>
      'Only buyers with an accepted contact request are listed.';

  @override
  String buyerOption(String name, String organisation) {
    return '$name · $organisation';
  }

  @override
  String get quantityLabel => 'Quantity (kg)';

  @override
  String get amountLabel => 'Amount (XAF)';

  @override
  String get scoresTitle => 'Scores saved with this sale';

  @override
  String scoresBody(int quality, String trust) {
    return 'Quality $quality/100 and Trust $trust/5.0 are attached automatically when completed.';
  }

  @override
  String get markCompleted => 'Mark as completed';

  @override
  String get savePending => 'Save as pending';

  @override
  String get cancel => 'Cancel';

  @override
  String get saleCompletedTitle => 'Sale marked as completed';

  @override
  String saleCompletedBody(int quantity, String buyer, String amount) {
    return '$quantity kg sold to $buyer for $amount XAF.';
  }

  @override
  String get salePendingTitle => 'Sale saved as pending';

  @override
  String salePendingBody(String buyer) {
    return 'Pending sale with $buyer saved. Mark it completed once handed over.';
  }

  @override
  String get recordDelivery => 'Record delivery';

  @override
  String get backToListings => 'Back to listings';

  @override
  String get errorQuantity => 'Enter a whole number of kg above 0.';

  @override
  String errorQuantityTooHigh(int remaining) {
    return 'Only $remaining kg remain.';
  }

  @override
  String get errorAmount => 'Enter an amount above 0 XAF.';

  @override
  String notBuiltYet(String feature) {
    return '$feature is not built yet';
  }

  @override
  String get backToRecordSale => 'Back to Record Sale';

  @override
  String get completedSale => 'Completed sale';

  @override
  String get statusCompleted => 'Completed';

  @override
  String saleSummary(String crop, int quantity) {
    return '$crop · $quantity kg';
  }

  @override
  String saleDetails(String buyer, String amount, String date) {
    return 'Buyer: $buyer · $amount XAF · $date';
  }

  @override
  String get expectedDate => 'Expected delivery date';

  @override
  String get wasDelivered => 'Was it delivered?';

  @override
  String get delivered => 'Delivered';

  @override
  String get notDelivered => 'Not delivered';

  @override
  String get deliveredOn => 'Delivered on';

  @override
  String get calculatedStatus => 'Calculated status';

  @override
  String get onTime => 'On time';

  @override
  String lateBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Late by $days days',
      one: 'Late by 1 day',
    );
    return '$_temp0';
  }

  @override
  String get saveDelivery => 'Save delivery record';

  @override
  String get deliverySavedTitle => 'Delivery record saved';

  @override
  String deliverySavedBody(String status) {
    return 'Recorded as \"$status\". Your trust score delivery factor has been updated.';
  }

  @override
  String get backToDashboard => 'Back to dashboard';

  @override
  String get errorDeliveredBeforeSale =>
      'Delivery cannot be before the sale date.';

  @override
  String get errorDeliveredInFuture => 'Delivery date cannot be in the future.';

  @override
  String get rateTitle => 'Rate seller';

  @override
  String get backToNotifications => 'Back to Notifications';

  @override
  String get notifications => 'Notifications';

  @override
  String rateSummary(String crop, int quantity, String amount) {
    return '$crop · $quantity kg · $amount XAF';
  }

  @override
  String completedOn(String date) {
    return 'Completed $date';
  }

  @override
  String rateQuestion(String name) {
    return 'How was your experience with $name?';
  }

  @override
  String starCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get ratingPoor => 'Poor';

  @override
  String get ratingFair => 'Fair';

  @override
  String get ratingGood => 'Good';

  @override
  String get ratingVeryGood => 'Very good';

  @override
  String get ratingExcellent => 'Excellent';

  @override
  String ratingValue(int stars, String word) {
    return '$stars / 5 · $word';
  }

  @override
  String get commentLabel => 'Comment (optional)';

  @override
  String get commentHint =>
      'Share feedback on produce freshness, packaging, or handoff...';

  @override
  String get trustNote =>
      'Your rating directly updates the farmer\'s public trust score.';

  @override
  String get sendRating => 'Send rating';

  @override
  String get notNow => 'Not now';

  @override
  String get ratingThanks => 'Thank you for rating';

  @override
  String ratingSentBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You rated this sale $count stars.',
      one: 'You rated this sale 1 star.',
    );
    return '$_temp0 $name\'s trust score has been updated.';
  }

  @override
  String get backToMarketplace => 'Back to marketplace';

  @override
  String get marketplace => 'Marketplace';
}
