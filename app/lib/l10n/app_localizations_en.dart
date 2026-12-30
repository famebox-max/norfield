// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Norfield';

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

  @override
  String get listingTitle => 'Listing detail';

  @override
  String get listingBack => 'Back';

  @override
  String get listingSetAlert => 'Set price or harvest alert';

  @override
  String get listingProfile => 'Farmer profile';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navMyFarms => 'My farms';

  @override
  String get navMyListings => 'My listings';

  @override
  String get navForecasts => 'Forecasts';

  @override
  String get navTrustScore => 'Trust score';

  @override
  String get stateLoading => 'Loading...';

  @override
  String get stateEmpty => 'Nothing here yet';

  @override
  String get stateError => 'Something went wrong';

  @override
  String get stateOffline => 'No internet connection';

  @override
  String get tryAgain => 'Try again';

  @override
  String listingHeading(String crop, int kg) {
    return '$crop · $kg kg';
  }

  @override
  String listingListed(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Listed $days days ago',
      one: 'Listed 1 day ago',
    );
    return '$_temp0';
  }

  @override
  String listingQualityPill(int score) {
    return 'Quality $score';
  }

  @override
  String listingTrustPill(String trust) {
    return 'Trust $trust';
  }

  @override
  String get listingForecastPill => 'Forecast';

  @override
  String get listingFarmVerified => 'Farm verified';

  @override
  String listingPrice(String price) {
    return '$price XAF / kg';
  }

  @override
  String listingStock(int kg, int min) {
    return '$kg kg available · Min. order $min kg';
  }

  @override
  String get listingInStock => 'In stock';

  @override
  String listingPhoto(String crop) {
    return 'Photo of $crop';
  }

  @override
  String get listingQualityTitle => 'Farm quality score';

  @override
  String listingOutOf(int score) {
    return '$score out of 100';
  }

  @override
  String listingUpdated(int minutes) {
    return 'Last updated $minutes minutes ago';
  }

  @override
  String get listingGood => 'Good';

  @override
  String get listingFair => 'Fair';

  @override
  String get listingSoil => 'Soil moisture';

  @override
  String get listingTemperature => 'Temperature';

  @override
  String get listingHumidity => 'Humidity';

  @override
  String get listingSunlight => 'Sunlight';

  @override
  String get listingTrend => '14-day quality trend';

  @override
  String get listingQualitySource =>
      'Computed from verified farm condition logs.';

  @override
  String get listingForecastTitle => 'Harvest forecast';

  @override
  String get listingWindow => 'Predicted harvest window';

  @override
  String listingConfidence(int percent) {
    return '$percent% confidence';
  }

  @override
  String get listingDaysLeft => 'Days left';

  @override
  String listingDays(int days) {
    return '$days days';
  }

  @override
  String get listingDataPoints => 'Data points';

  @override
  String listingLogs(int count) {
    return '$count logs';
  }

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsSubtitle =>
      'Harvest alerts, pre-order matches, and platform updates.';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get filterAll => 'All';

  @override
  String get filterUnread => 'Unread';

  @override
  String get filterHarvest => 'Harvest alerts';

  @override
  String get filterSystem => 'System';

  @override
  String filterCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get listingAlerted => 'Alerted';

  @override
  String listingBuyers(int count) {
    return '$count buyers';
  }

  @override
  String listingGenerated(int days) {
    return 'Generated after $days days of farm data.';
  }

  @override
  String get listingAboutTitle => 'About the farmer';

  @override
  String listingMember(String town, String region, String date) {
    return '$town, $region · Member since $date';
  }

  @override
  String listingSales(int count) {
    return '$count sales';
  }

  @override
  String get listingCompletion => 'Order completion (40%)';

  @override
  String get listingOnTime => 'On-time delivery (30%)';

  @override
  String get listingRatings => 'Buyer ratings (20%)';

  @override
  String get listingProfileComplete => 'Profile completeness (10%)';

  @override
  String get listingContact => 'Contact farmer';

  @override
  String get listingPreOrderAlert => 'Register pre-order alert';

  @override
  String get listingRequestType => 'Request type';

  @override
  String get listingEnquiry => 'General enquiry';

  @override
  String get listingPreOrder => 'Pre-order reservation';

  @override
  String get listingMessage => 'Message (optional)';

  @override
  String get listingMessageHint =>
      'Ask about delivery, packaging, or volume...';

  @override
  String get listingSend => 'Send request';

  @override
  String listingSentTitle(String farmer) {
    return 'Request sent to $farmer';
  }

  @override
  String get listingSentBody =>
      'The farmer\'s phone number will appear here once they accept your request.';

  @override
  String get marketSubtitle =>
      'Browse quality-verified produce directly from local farms.';

  @override
  String get marketSearch => 'Search crop, region, or farmer...';

  @override
  String get marketAll => 'All produce';

  @override
  String get marketVegetables => 'Vegetables';

  @override
  String get marketRoots => 'Roots & Tubers';

  @override
  String get marketFruits => 'Fruits';

  @override
  String get marketQuality80 => 'Quality 80+';

  @override
  String get marketForecastReady => 'Forecast ready';

  @override
  String marketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listings found',
      one: '1 listing found',
    );
    return '$_temp0';
  }

  @override
  String get marketSortQuality => 'Sort: Quality score';

  @override
  String get marketSortTrust => 'Sort: Trust score';

  @override
  String get marketSortPrice => 'Sort: Lowest price';

  @override
  String marketHarvest(String window, int percent) {
    return 'Harvest: $window · $percent% conf.';
  }

  @override
  String get marketSetAlert => 'Set alert';

  @override
  String get marketView => 'View';

  @override
  String get marketEmptyTitle => 'No listings match your filters';

  @override
  String get marketEmptyHint =>
      'Try clearing your search or choosing another category.';

  @override
  String get marketClear => 'Clear filters';

  @override
  String get marketNavAlerts => 'My alerts';

  @override
  String get marketNavNotifications => 'Notifications';

  @override
  String get myAlerts => 'My alerts';

  @override
  String get accountMenu => 'Account menu';

  @override
  String get welcomePage => 'Welcome page';

  @override
  String get logOut => 'Log out';

  @override
  String get profile => 'Profile';

  @override
  String get emptyTitle => 'No notifications yet';

  @override
  String get emptyHint => 'Set a harvest alert and matches will appear here.';

  @override
  String get emptyFilterTitle => 'Nothing in this filter';

  @override
  String get emptyFilterHint => 'Choose All to see your other notifications.';

  @override
  String get alertsTitle => 'My alerts';

  @override
  String get alertsNewAlert => 'New alert';

  @override
  String get alertsFormTitle => 'New harvest alert';

  @override
  String get alertsCrop => 'Crop or category';

  @override
  String get alertsAnyCrop => 'Any crop';

  @override
  String alertsCategory(String name) {
    return 'Category: $name';
  }

  @override
  String get alertsRegion => 'Region';

  @override
  String get alertsAnyRegion => 'Any region';

  @override
  String get alertsQualityLabel => 'Min quality (0–100)';

  @override
  String get alertsQualityError =>
      'Enter a whole number from 0 to 100, or leave it blank.';

  @override
  String get alertsTrustLabel => 'Min trust score';

  @override
  String get alertsAny => 'Any';

  @override
  String get alertsQuantityLabel => 'Minimum quantity (kg, optional)';

  @override
  String get alertsQuantityError => 'Enter 0 or more, or leave it blank.';

  @override
  String get alertsSave => 'Save alert';

  @override
  String get alertsCancel => 'Cancel';

  @override
  String get alertsAnyQuality => 'Any quality';

  @override
  String get alertsRegisteredToday => 'Registered today · No forecast yet';

  @override
  String get alertsSaved => 'Alert saved.';

  @override
  String get alertsEditTitle => 'Edit harvest alert';

  @override
  String get alertsEdit => 'Edit';

  @override
  String get alertsRemove => 'Remove';

  @override
  String get alertsReactivate => 'Reactivate';

  @override
  String get alertsAreYouSure => 'Are you sure?';

  @override
  String get alertsPausedToday => 'Paused today';

  @override
  String alertsFarmerTrust(String trust) {
    return 'Farmer trust score: $trust';
  }

  @override
  String get alertsViewListing => 'View listing';

  @override
  String get alertsListingGone => 'This listing is no longer available.';

  @override
  String get alertsTotal => 'Total set';

  @override
  String get alertsSubtitle =>
      'Get notified when matching harvests are forecast.';

  @override
  String get alertsEmptyTitle => 'You have no alerts yet.';

  @override
  String get alertsEmptyHint =>
      'Set an alert to hear about harvests before they reach the market.';

  @override
  String get alertsTriggered => 'Triggered';

  @override
  String get alertsWatching => 'Watching';

  @override
  String get alertsInactive => 'Inactive';

  @override
  String alertsMinQuality(int score) {
    return 'Quality $score+';
  }

  @override
  String alertsMinTrust(String score) {
    return 'Trust $score+';
  }

  @override
  String get alertsAnyTrust => 'Any trust';

  @override
  String alertsMinQuantity(int kg) {
    return '$kg+ kg';
  }

  @override
  String get alertsAnyQuantity => 'Any quantity';

  @override
  String alertsForecast(String window) {
    return 'Harvest forecast available · $window';
  }

  @override
  String alertsMatch(String farmer, String town, int quality, int confidence) {
    return '$farmer · $town · Quality $quality · $confidence% conf.';
  }
}
