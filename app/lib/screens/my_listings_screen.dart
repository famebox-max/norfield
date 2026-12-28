import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:farmlink/data/fake_my_listings_data.dart';

enum _ListingTab { all, active, sold, draft }
enum _SortOption { newest, price, quality }

class MyListingsScreen extends StatefulWidget {
  const MyListingsScreen({
    super.key,
    this.initialListings = fakeFarmerListings,
    this.onCreateListing,
    this.onEditListing,
    this.onRecordSale,
  });

  final List<FarmerListingItem> initialListings;
  final VoidCallback? onCreateListing;
  final VoidCallback? onEditListing;
  final VoidCallback? onRecordSale;

  @override
  State<MyListingsScreen> createState() => _MyListingsScreenState();
}

class _MyListingsScreenState extends State<MyListingsScreen> {
  late List<FarmerListingItem> _items;
  _ListingTab _selectedTab = _ListingTab.all;
  String _selectedFarm = 'all';
  _SortOption _sortBy = _SortOption.newest;
  String? _toastMessage;
  bool _avatarMenuOpen = false;

  @override
  void initState() {
    super.initState();
    _items = List<FarmerListingItem>.from(widget.initialListings);
  }

  void _showNotice(String message) {
    setState(() => _toastMessage = message);
  }

  void _delist(String id) {
    setState(() {
      _items = _items
          .map((item) => item.id == id
              ? item.copyWith(status: ListingStatus.delisted)
              : item)
          .toList();
      _toastMessage = 'Listing delisted from the marketplace.';
    });
  }

  void _publish(String id) {
    setState(() {
      _items = _items
          .map((item) => item.id == id
              ? item.copyWith(status: ListingStatus.active)
              : item)
          .toList();
      _toastMessage = 'Draft published! Matching buyers have been notified.';
    });
  }

  List<FarmerListingItem> get _filteredItems {
    final filtered = _items.where((item) {
      final matchesTab = switch (_selectedTab) {
        _ListingTab.all => true,
        _ListingTab.active => item.status == ListingStatus.active,
        _ListingTab.sold => item.status == ListingStatus.sold,
        _ListingTab.draft => item.status == ListingStatus.draft,
      };
      final matchesFarm =
          _selectedFarm == 'all' || item.farmId == _selectedFarm;
      return matchesTab && matchesFarm;
    }).toList();

    filtered.sort((a, b) => switch (_sortBy) {
          _SortOption.newest => a.ageOrder.compareTo(b.ageOrder),
          _SortOption.price => b.pricePerKgXaf.compareTo(a.pricePerKgXaf),
          _SortOption.quality =>
            (b.qualityScore ?? -1).compareTo(a.qualityScore ?? -1),
        });
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final totalCount = _items.length;
    final activeCount =
        _items.where((e) => e.status == ListingStatus.active).length;
    final soldCount =
        _items.where((e) => e.status == ListingStatus.sold).length;
    final draftCount =
        _items.where((e) => e.status == ListingStatus.draft).length;
    final visibleItems = _filteredItems;

    return Scaffold(
      backgroundColor: const Color(0xFFF1EFE8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF3B6D11),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.eco, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 8),
            const Text(
              'Norfield',
              style: TextStyle(
                color: Color(0xFF27500A),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications, 3 unread',
            onPressed: () =>
                _showNotice('Notifications (S18) is queued next in the build.'),
            icon: const Badge(
              label: Text('3'),
              child: Icon(Icons.notifications_outlined),
            ),
          ),
          PopupMenuButton<String>(
            tooltip: 'Account menu',
            initialValue: _avatarMenuOpen ? 'open' : null,
            onOpened: () => setState(() => _avatarMenuOpen = true),
            onCanceled: () => setState(() => _avatarMenuOpen = false),
            onSelected: (value) {
              setState(() => _avatarMenuOpen = false);
              if (value == 'home') context.go('/');
              if (value == 'logout') context.go('/login');
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                enabled: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Jean Mbarga',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('Farmer · West Region', style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),
              PopupMenuItem(value: 'home', child: Text('Welcome page')),
              PopupMenuItem(value: 'logout', child: Text('Log out')),
            ],
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: const Color(0xFFEAF3DE),
                child: const Text(
                  'JM',
                  style: TextStyle(
                    color: Color(0xFF27500A),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          if (_toastMessage != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFE1F5EE),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFF0F6E56)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline,
                      size: 20, color: Color(0xFF085041)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _toastMessage!,
                      style: const TextStyle(color: Color(0xFF085041)),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () => setState(() => _toastMessage = null),
                  ),
                ],
              ),
            ),
          ],

          // Header + New listing CTA
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My listings',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A18),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Track active offers, drafts, and completed sales.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF5F5E5A),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: widget.onCreateListing ??
                    () => context.go('/listing-form'),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('New listing'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 48),
                  backgroundColor: const Color(0xFF3B6D11),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 4 Metric cards
          Row(
            children: [
              Expanded(child: _MetricTile(label: 'Total', value: '$totalCount')),
              const SizedBox(width: 6),
              Expanded(
                child: _MetricTile(
                  label: 'Active',
                  value: '$activeCount',
                  valueColor: const Color(0xFF27500A),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(child: _MetricTile(label: 'Sold', value: '$soldCount')),
              const SizedBox(width: 6),
              Expanded(
                child: _MetricTile(
                  label: 'Drafts',
                  value: '$draftCount',
                  containerColor: const Color(0xFFFAEEDA),
                  borderColor: const Color(0xFFFAC775),
                  valueColor: const Color(0xFF854F0B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Status filter tabs
          SegmentedButton<_ListingTab>(
            segments: [
              ButtonSegment(value: _ListingTab.all, label: Text('All ($totalCount)')),
              ButtonSegment(
                value: _ListingTab.active,
                label: Text('Active ($activeCount)'),
              ),
              ButtonSegment(
                value: _ListingTab.sold,
                label: Text('Sold ($soldCount)'),
              ),
              ButtonSegment(
                value: _ListingTab.draft,
                label: Text('Drafts ($draftCount)'),
              ),
            ],
            selected: {_selectedTab},
            onSelectionChanged: (selection) {
              setState(() => _selectedTab = selection.first);
            },
          ),
          const SizedBox(height: 10),

          // Farm + Sort controls
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: _selectedFarm,
                  decoration: const InputDecoration(
                    isDense: true,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'all', child: Text('All farms')),
                    DropdownMenuItem(
                      value: 'farm1',
                      child: Text('Bamenda Highlands'),
                    ),
                    DropdownMenuItem(
                      value: 'farm2',
                      child: Text('Mbouda Valley'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _selectedFarm = value);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonFormField<_SortOption>(
                  initialValue: _sortBy,
                  decoration: const InputDecoration(
                    isDense: true,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: _SortOption.newest,
                      child: Text('Sort: Newest'),
                    ),
                    DropdownMenuItem(
                      value: _SortOption.price,
                      child: Text('Sort: Price'),
                    ),
                    DropdownMenuItem(
                      value: _SortOption.quality,
                      child: Text('Sort: Quality'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _sortBy = value);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Cards or Empty state
          if (visibleItems.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFD3D1C7)),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.inventory_2_outlined,
                    size: 36,
                    color: Color(0xFF5F5E5A),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'No listings yet',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'No produce listings match your current filter.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF5F5E5A)),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: widget.onCreateListing ??
                        () => context.go('/listing-form'),
                    child: const Text('New listing'),
                  ),
                ],
              ),
            )
          else
            ...visibleItems.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ListingCard(
                  item: item,
                  onEdit: widget.onEditListing ??
                      () => context.go('/listing-form?mode=edit'),
                  onRecordSale:
                      widget.onRecordSale ?? () => context.go('/record-sale'),
                  onDelist: () => _delist(item.id),
                  onPublish: () => _publish(item.id),
                  onViewTrust: () => _showNotice(
                    'Trust Score (S12) is queued next in the build.',
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 2,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              context.go('/dashboard');
            case 1:
              context.go('/farms');
            case 2:
              context.go('/my-listings');
            case 3:
              context.go('/forecast');
            case 4:
              _showNotice('Trust Score (S12) is queued next in the build.');
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.agriculture_outlined),
            label: 'My farms',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2),
            label: 'Listings',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_available_outlined),
            label: 'Forecasts',
          ),
          NavigationDestination(
            icon: Icon(Icons.verified_user_outlined),
            label: 'Trust',
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    this.containerColor = Colors.white,
    this.borderColor = const Color(0xFFD3D1C7),
    this.valueColor = const Color(0xFF1A1A18),
  });

  final String label;
  final String value;
  final Color containerColor;
  final Color borderColor;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF5F5E5A)),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _ListingCard extends StatelessWidget {
  const _ListingCard({
    required this.item,
    required this.onEdit,
    required this.onRecordSale,
    required this.onDelist,
    required this.onPublish,
    required this.onViewTrust,
  });

  final FarmerListingItem item;
  final VoidCallback onEdit;
  final VoidCallback onRecordSale;
  final VoidCallback onDelist;
  final VoidCallback onPublish;
  final VoidCallback onViewTrust;

  @override
  Widget build(BuildContext context) {
    final isDraft = item.status == ListingStatus.draft;
    final isSold = item.status == ListingStatus.sold;
    final isDelisted = item.status == ListingStatus.delisted;

    final (badgeText, badgeBg, badgeFg) = switch (item.status) {
      ListingStatus.active => (
          'Active',
          const Color(0xFFEAF3DE),
          const Color(0xFF27500A),
        ),
      ListingStatus.draft => (
          'Draft',
          const Color(0xFFFAEEDA),
          const Color(0xFF854F0B),
        ),
      ListingStatus.sold => (
          'Sold',
          const Color(0xFFE8E5DC),
          const Color(0xFF444441),
        ),
      ListingStatus.delisted => (
          'Delisted',
          const Color(0xFFFCEBEB),
          const Color(0xFFA32D2D),
        ),
    };

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDraft ? const Color(0xFFFAC775) : const Color(0xFFD3D1C7),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (item.imageUrl != null)
            SizedBox(
              height: 140,
              child: Image.network(
                item.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: const Color(0xFFE8E5DC),
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_outlined, size: 32),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (item.metaLine != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              item.metaLine!,
                              style: const TextStyle(color: Color(0xFF5F5E5A)),
                            ),
                          ],
                          if (item.soldSummary != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              item.soldSummary!,
                              style: const TextStyle(color: Color(0xFF5F5E5A)),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        badgeText,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: badgeFg,
                        ),
                      ),
                    ),
                  ],
                ),
                if (!isDraft && !isSold) ...[
                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${item.pricePerKgXaf} XAF/kg',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Wrap(
                        spacing: 6,
                        children: [
                          if (item.qualityScore != null)
                            _ChipTag(
                              text: 'Quality ${item.qualityScore}',
                              bg: const Color(0xFFE1F5EE),
                              fg: const Color(0xFF085041),
                            ),
                          _ChipTag(
                            text: item.hasForecast
                                ? 'Forecast'
                                : 'No forecast yet',
                            bg: item.hasForecast
                                ? const Color(0xFFFAEEDA)
                                : const Color(0xFFE8E5DC),
                            fg: item.hasForecast
                                ? const Color(0xFF854F0B)
                                : const Color(0xFF5F5E5A),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${item.buyersAlerted} buyers alerted',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF5F5E5A),
                        ),
                      ),
                      Text(
                        item.inquiriesCount > 0
                            ? '${item.inquiriesCount} buyer inquiries'
                            : 'No inquiries yet',
                        style: TextStyle(
                          fontSize: 12,
                          color: item.inquiriesCount > 0
                              ? const Color(0xFF185FA5)
                              : const Color(0xFF5F5E5A),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onEdit,
                          child: const Text('Edit'),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: FilledButton.tonal(
                          onPressed: onRecordSale,
                          child: const Text('Record sale'),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isDelisted ? null : onDelist,
                          child: Text(isDelisted ? 'Delisted' : 'Delist'),
                        ),
                      ),
                    ],
                  ),
                ] else if (isDraft) ...[
                  const SizedBox(height: 10),
                  const Text(
                    'Saved as draft, not visible to buyers yet.',
                    style: TextStyle(color: Color(0xFF854F0B)),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onEdit,
                          child: const Text('Edit'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton(
                          onPressed: onPublish,
                          child: const Text('Publish'),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  if (item.trustNote != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      item.trustNote!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF27500A),
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: onViewTrust,
                    child: const Text('View record'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChipTag extends StatelessWidget {
  const _ChipTag({required this.text, required this.bg, required this.fg});

  final String text;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(4)),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: fg),
      ),
    );
  }
}
