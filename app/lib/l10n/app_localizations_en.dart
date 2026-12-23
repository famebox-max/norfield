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
  String get marketplace => 'Marketplace';

  @override
  String get myAlerts => 'My alerts';

  @override
  String get accountMenu => 'Account menu';

  @override
  String get welcomePage => 'Welcome page';

  @override
  String get logOut => 'Log out';

  @override
  String notBuiltYet(String feature) {
    return '$feature is not built yet';
  }

  @override
  String get emptyTitle => 'No notifications yet';

  @override
  String get emptyHint => 'Set a harvest alert and matches will appear here.';

  @override
  String get emptyFilterTitle => 'Nothing in this filter';

  @override
  String get emptyFilterHint => 'Choose All to see your other notifications.';
}
