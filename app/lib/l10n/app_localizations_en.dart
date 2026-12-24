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
}
