// Purpose: Widgets shared by the Norfield screens.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

void notice(BuildContext context, String screen) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$screen is not built yet.')));
}

/// Bordered rounded box used for almost every card.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.color = C.surface,
    this.borderColor = C.outline,
    this.padding = const EdgeInsets.all(12),
  });

  final Widget child;
  final Color color;
  final Color borderColor;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor),
        ),
        child: child,
      );
}

class Pill extends StatelessWidget {
  const Pill(this.text,
      {super.key,
      this.bg = C.primaryContainer,
      this.fg = C.onPrimaryContainer,
      this.borderColor,
      this.dot});

  final String text;
  final Color bg;
  final Color fg;
  final Color? borderColor;
  final Color? dot;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(4),
          border:
              borderColor == null ? null : Border.all(color: borderColor!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (dot != null) ...[
              Icon(Icons.circle, size: 8, color: dot),
              const SizedBox(width: 4),
            ],
            Text(text, style: T.small(fg)),
          ],
        ),
      );
}

class ProgressBar extends StatelessWidget {
  const ProgressBar(this.value,
      {super.key, this.color = C.primary, this.height = 6});

  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(99),
        child: LinearProgressIndicator(
          value: value,
          minHeight: height,
          color: color,
          backgroundColor: C.container,
        ),
      );
}

/// Equal-width, equal-height cells in rows of [columns].
class EqualGrid extends StatelessWidget {
  const EqualGrid(
      {super.key, required this.children, this.columns = 2, this.gap = 8});

  final List<Widget> children;
  final int columns;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += columns) {
      if (i > 0) rows.add(SizedBox(height: gap));
      rows.add(IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var j = 0; j < columns; j++) ...[
              if (j > 0) SizedBox(width: gap),
              Expanded(
                child: i + j < children.length
                    ? children[i + j]
                    : const SizedBox(),
              ),
            ],
          ],
        ),
      ));
    }
    return Column(children: rows);
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Expanded(
                child: Text(title,
                    style: T.headlineMd(C.onPrimaryContainer))),
            ?trailing,
          ],
        ),
      );
}

/// The shared top bar: title, notification bell and profile menu.
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({super.key, required this.onNotifications, this.title});

  final VoidCallback onNotifications;
  final String? title; // Shows "Norfield" if not given.

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      toolbarHeight: 64,
      backgroundColor: C.surface,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      shape: const Border(bottom: BorderSide(color: C.container)),
      titleSpacing: 20,
      title: Row(children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
              color: C.primary, borderRadius: BorderRadius.circular(8)),
          child: const Icon(Icons.eco, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(title ?? l10n.brand,
              overflow: TextOverflow.ellipsis,
              style: T.headlineMd(C.onPrimaryContainer)),
        ),
      ]),
      actions: [
        IconButton(
          tooltip: l10n.notifications,
          onPressed: onNotifications,
          icon: const Badge(
            label: Text('3'), // Fake unread number.
            backgroundColor: C.primary,
            child: Icon(Icons.notifications_outlined),
          ),
        ),
        PopupMenuButton<String>(
          tooltip: l10n.accountMenu,
          position: PopupMenuPosition.under,
          onSelected: (value) {
            if (value == 'logout') {
              context.go('/login');
            } else {
              notice(context, l10n.profile);
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(value: 'profile', child: Text(l10n.profile)),
            PopupMenuItem(value: 'logout', child: Text(l10n.logOut)),
          ],
          icon: CircleAvatar(
            radius: 16,
            backgroundColor: C.primaryContainer,
            child: Text('JM', style: T.label(C.onPrimaryContainer)),
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }
}

class FarmerNavBar extends StatelessWidget {
  const FarmerNavBar({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: index,
      backgroundColor: C.surface,
      indicatorColor: C.primaryContainer,
      onDestinationSelected: (i) {
        if (i == index) return;
        switch (i) {
          case 0:
            context.go('/dashboard');
          case 1:
            context.go('/farms');
          case 2:
            notice(context, 'My Listings');
          case 3:
            context.push('/forecast');
          case 4:
            notice(context, 'Trust Score');
        }
      },
      destinations: [
        NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            label: AppLocalizations.of(context)!.navDashboard),
        NavigationDestination(
            icon: const Icon(Icons.agriculture_outlined),
            label: AppLocalizations.of(context)!.navMyFarms),
        NavigationDestination(
            icon: const Icon(Icons.inventory_2_outlined),
            label: AppLocalizations.of(context)!.navMyListings),
        NavigationDestination(
            icon: const Icon(Icons.event_available_outlined),
            label: AppLocalizations.of(context)!.navForecasts),
        NavigationDestination(
            icon: const Icon(Icons.verified_user_outlined),
            label: AppLocalizations.of(context)!.navTrustScore),
      ],
    );
  }
}

/// Bottom bar for buyers: Marketplace, My alerts, Notifications.
class BuyerNavBar extends StatelessWidget {
  const BuyerNavBar({super.key, required this.index});

  final int index; // Which tab is highlighted.

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return NavigationBar(
      selectedIndex: index,
      backgroundColor: C.surface,
      indicatorColor: C.buyerContainer,
      onDestinationSelected: (i) {
        if (i == index) return;
        context.go(['/marketplace', '/alerts', '/notifications'][i]);
      },
      destinations: [
        NavigationDestination(
            icon: const Icon(Icons.storefront_outlined),
            label: l10n.marketplace),
        NavigationDestination(
            icon: const Icon(Icons.notifications_active_outlined),
            label: l10n.marketNavAlerts),
        NavigationDestination(
            icon: const Icon(Icons.notifications_outlined),
            label: l10n.marketNavNotifications),
      ],
    );
  }
}

enum StatusType { loading, empty, error, offline }

/// Loading, nothing here, error and no internet messages.
class StatusMessage extends StatelessWidget {
  const StatusMessage(this.type, {super.key, this.onRetry});

  final StatusType type;
  final VoidCallback? onRetry; // Runs when "Try again" is tapped.

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (icon, text) = switch (type) {
      StatusType.loading => (Icons.hourglass_empty, l10n.stateLoading),
      StatusType.empty => (Icons.inbox_outlined, l10n.stateEmpty),
      StatusType.error => (Icons.error_outline, l10n.stateError),
      StatusType.offline => (Icons.wifi_off, l10n.stateOffline),
    };
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (type == StatusType.loading)
            const CircularProgressIndicator()
          else
            Icon(icon, size: 48, color: C.muted),
          const SizedBox(height: 12),
          Text(text, style: T.bodyLg(), textAlign: TextAlign.center),
          if (type == StatusType.error || type == StatusType.offline) ...[
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: Text(l10n.tryAgain)),
          ],
        ],
      ),
    );
  }
}