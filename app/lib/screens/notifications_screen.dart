// S18 Notifications (issue #12). Fake data only.
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../widgets/norfield_widgets.dart';

// Tokens from s18_notifications.html. Move to the shared theme later.
const _primary = Color(0xFF3B6D11);
const _primaryBox = Color(0xFFEAF3DE);
const _onPrimaryBox = Color(0xFF27500A);
const _tertiary = Color(0xFF854F0B);
const _buyer = Color(0xFF185FA5);
const _buyerBox = Color(0xFFE6F1FB);
const _error = Color(0xFFA32D2D);
const _ink = Color(0xFF1A1A18);
const _body = Color(0xFF444441);
const _muted = Color(0xFF5F5E5A);
const _outline = Color(0xFFD3D1C7);
const _page = Color(0xFFF1EFE8);
const _soft = Color(0xFFE8E5DC);

// These need the fonts declared in pubspec.yaml; otherwise Flutter falls back.
const _headline = 'Faustina';
const _sans = 'Instrument Sans';

enum NotificationType { alertMatch, preOrder, alertRegistered, system }

enum NotificationFilter { all, unread, harvest, system }

class AppNotification {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.time,
    this.actionLabel,
    this.isRead = false,
  });

  final String id;
  final NotificationType type;
  final String title;
  final String message;
  final String time; // Becomes a DateTime when real data arrives.
  final String? actionLabel;
  final bool isRead;

  bool get isHarvest => type != NotificationType.system;

  AppNotification markRead() => AppNotification(
    id: id,
    type: type,
    title: title,
    message: message,
    time: time,
    actionLabel: actionLabel,
    isRead: true,
  );
}

const fakeNotifications = <AppNotification>[
  AppNotification(
    id: '1',
    type: NotificationType.alertMatch,
    title: 'Harvest forecast matched your alert',
    message:
        'Roma Tomatoes (Jan 1 – Jan 8, Quality 84) at Bamenda Highlands '
        'Farm matches your alert.',
    time: 'Today, 09:14',
    actionLabel: 'View listing',
  ),
  AppNotification(
    id: '2',
    type: NotificationType.preOrder,
    title: 'Pre-order window open',
    message:
        'Plantain harvest at Bafoussam Farm is forecasted for '
        'Jan 4 – Jan 10 (84% conf.).',
    time: 'Yesterday, 16:40',
    actionLabel: 'View listing',
  ),
  AppNotification(
    id: '3',
    type: NotificationType.alertRegistered,
    title: 'Alert registered',
    message:
        'You will be notified when Irish Potatoes (Quality 75+) has a '
        'forecast.',
    time: 'Dec 10',
    actionLabel: 'View alert',
    isRead: true,
  ),
  AppNotification(
    id: '4',
    type: NotificationType.system,
    title: 'Welcome to Norfield',
    message:
        'Your buyer account is active. Set harvest alerts to hear about '
        'upcoming produce first.',
    time: 'Dec 1',
    isRead: true,
  ),
];

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, this.initial = fakeNotifications});

  /// Pass `const []` to check the empty message.
  final List<AppNotification> initial;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<AppNotification> _items = List.of(widget.initial);
  NotificationFilter _filter = NotificationFilter.all;

  List<AppNotification> _matching(NotificationFilter f) => _items.where((n) {
    return switch (f) {
      NotificationFilter.all => true,
      NotificationFilter.unread => !n.isRead,
      NotificationFilter.harvest => n.isHarvest,
      NotificationFilter.system => !n.isHarvest,
    };
  }).toList();

  void _markRead(String id) => setState(() {
    _items = [for (final n in _items) n.id == id ? n.markRead() : n];
  });

  void _markAllRead() => setState(() {
    _items = [for (final n in _items) n.markRead()];
  });

  AppLocalizations get _l10n => AppLocalizations.of(context)!;

  void _soon(String what) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(_l10n.notBuiltYet(what))));

  @override
  Widget build(BuildContext context) {
    final visible = _matching(_filter);
    final unread = _matching(NotificationFilter.unread).length;

    return Scaffold(
      backgroundColor: _page,
      appBar: _appBar(unread),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n.notificationsTitle,
                      style: const TextStyle(
                        fontFamily: _headline,
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: _ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _l10n.notificationsSubtitle,
                      style: const TextStyle(fontFamily: _sans, color: _muted),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: unread == 0 ? null : _markAllRead,
                style: TextButton.styleFrom(foregroundColor: _buyer),
                child: Text(_l10n.markAllRead),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _tab(NotificationFilter.all, _l10n.filterAll),
                _tab(NotificationFilter.unread, _l10n.filterUnread),
                _tab(NotificationFilter.harvest, _l10n.filterHarvest),
                _tab(NotificationFilter.system, _l10n.filterSystem),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (visible.isEmpty)
            _EmptyMessage(hasAny: _items.isNotEmpty)
          else
            for (final n in visible)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _NotificationCard(
                  notification: n,
                  onTap: () => _markRead(n.id),
                  onAction: () {
                    _markRead(n.id);
                    _soon(n.actionLabel!);
                  },
                ),
              ),
        ],
      ),
      bottomNavigationBar: const BuyerNavBar(index: 2),
    );
  }

  AppBar _appBar(int unread) => AppBar(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    automaticallyImplyLeading: false,
    shape: const Border(bottom: BorderSide(color: _soft)),
    title: const Row(
      children: [
        Icon(Icons.eco, color: _primary, size: 28),
        SizedBox(width: 8),
        Text(
          'Norfield',
          style: TextStyle(
            fontFamily: _headline,
            fontSize: 20,
            color: _onPrimaryBox,
          ),
        ),
      ],
    ),
    actions: [
      IconButton(
        tooltip: _l10n.notificationsTitle,
        onPressed: () {},
        icon: Badge(
          isLabelVisible: unread > 0,
          label: Text('$unread'),
          backgroundColor: _buyer,
          child: const Icon(Icons.notifications_outlined, color: _buyer),
        ),
      ),
      PopupMenuButton<String>(
        tooltip: _l10n.accountMenu,
        onSelected: _soon,
        icon: const CircleAvatar(
          radius: 16,
          backgroundColor: _buyerBox,
          foregroundColor: _buyer,
          child: Text('CM', style: TextStyle(fontSize: 13)),
        ),
        itemBuilder: (_) => [
          // Name and region are fake user data, not interface text.
          const PopupMenuItem(
            enabled: false,
            child: Text('Claire Mballa\nBuyer · Littoral'),
          ),
          PopupMenuItem(
            value: _l10n.welcomePage,
            child: Text(_l10n.welcomePage),
          ),
          PopupMenuItem(
            value: _l10n.logOut,
            child: Text(_l10n.logOut, style: const TextStyle(color: _error)),
          ),
        ],
      ),
    ],
  );

  Widget _tab(NotificationFilter filter, String label) {
    final selected = _filter == filter;
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: ChoiceChip(
        label: Text(_l10n.filterCount(label, _matching(filter).length)),
        selected: selected,
        showCheckmark: false,
        selectedColor: _buyer,
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          fontFamily: _sans,
          color: selected ? Colors.white : _ink,
        ),
        shape: const StadiumBorder(side: BorderSide(color: _outline)),
        onSelected: (_) => setState(() => _filter = filter),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.notification,
    required this.onTap,
    required this.onAction,
  });

  final AppNotification notification;
  final VoidCallback onTap;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final n = notification;
    final (icon, color, box) = switch (n.type) {
      NotificationType.alertMatch => (
        Icons.notifications_active,
        _buyer,
        Colors.white,
      ),
      NotificationType.preOrder => (
        Icons.event_available,
        _tertiary,
        Colors.white,
      ),
      NotificationType.alertRegistered => (
        Icons.check_circle,
        _onPrimaryBox,
        _primaryBox,
      ),
      NotificationType.system => (Icons.campaign, _body, _soft),
    };

    return Material(
      color: n.isRead ? Colors.white : _buyerBox,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: n.isRead ? _outline : _buyer),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: n.isRead ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: box,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            n.title,
                            style: const TextStyle(
                              fontFamily: _sans,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: _ink,
                            ),
                          ),
                        ),
                        if (!n.isRead)
                          Icon(
                            Icons.circle,
                            size: 8,
                            color: _buyer,
                            semanticLabel: AppLocalizations.of(context)!
                                .filterUnread,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      n.message,
                      style: TextStyle(
                        fontFamily: _sans,
                        color: n.isRead ? _muted : _body,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          n.time,
                          style: const TextStyle(fontSize: 12, color: _muted),
                        ),
                        if (n.actionLabel != null)
                          TextButton(
                            onPressed: onAction,
                            style: TextButton.styleFrom(
                              foregroundColor: _buyer,
                            ),
                            child: Text(n.actionLabel!),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyMessage extends StatelessWidget {
  const _EmptyMessage({required this.hasAny});

  /// True when notifications exist but none match the selected filter.
  final bool hasAny;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          const Icon(Icons.notifications_none, size: 48, color: _muted),
          const SizedBox(height: 12),
          Text(
            hasAny ? l10n.emptyFilterTitle : l10n.emptyTitle,
            style: const TextStyle(
              fontFamily: _headline,
              fontSize: 17,
              color: _ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            hasAny ? l10n.emptyFilterHint : l10n.emptyHint,
            textAlign: TextAlign.center,
            style: const TextStyle(fontFamily: _sans, color: _muted),
          ),
        ],
      ),
    );
  }
}
