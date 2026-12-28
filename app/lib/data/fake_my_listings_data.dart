enum ListingStatus { active, draft, sold, delisted }

class FarmerListingItem {
  const FarmerListingItem({
    required this.id,
    required this.title,
    required this.farmId,
    required this.farmLabel,
    required this.pricePerKgXaf,
    required this.status,
    required this.ageOrder,
    this.imageUrl,
    this.metaLine,
    this.qualityScore,
    this.hasForecast = false,
    this.buyersAlerted = 0,
    this.inquiriesCount = 0,
    this.soldSummary,
    this.trustNote,
  });

  final String id;
  final String title;
  final String farmId;
  final String farmLabel;
  final int pricePerKgXaf;
  final ListingStatus status;
  final int ageOrder;
  final String? imageUrl;
  final String? metaLine;
  final int? qualityScore;
  final bool hasForecast;
  final int buyersAlerted;
  final int inquiriesCount;
  final String? soldSummary;
  final String? trustNote;

  FarmerListingItem copyWith({
    ListingStatus? status,
    int? buyersAlerted,
    int? inquiriesCount,
  }) {
    return FarmerListingItem(
      id: id,
      title: title,
      farmId: farmId,
      farmLabel: farmLabel,
      pricePerKgXaf: pricePerKgXaf,
      status: status ?? this.status,
      ageOrder: ageOrder,
      imageUrl: imageUrl,
      metaLine: metaLine,
      qualityScore: qualityScore,
      hasForecast: hasForecast,
      buyersAlerted: buyersAlerted ?? this.buyersAlerted,
      inquiriesCount: inquiriesCount ?? this.inquiriesCount,
      soldSummary: soldSummary,
      trustNote: trustNote,
    );
  }
}

const List<FarmerListingItem> fakeFarmerListings = [
  FarmerListingItem(
    id: 'lst-1',
    title: 'Roma Tomatoes · 200 kg',
    farmId: 'farm1',
    farmLabel: 'Bamenda Highlands, West',
    pricePerKgXaf: 450,
    status: ListingStatus.active,
    ageOrder: 1,
    imageUrl:
        'https://lh3.googleusercontent.com/aida/ALJJyrC8JFVzpGMbfo5VDFmQOmnuHVZ7gxtbP9F0vmvZbwVqMR68C3ET0CX6qpFqKuWBlbT5cu5Lv9EHrW_DVUpnBw-VwQipiMBYuj3SFzUAThZe6PJTlBZy_tQbkZzoGuA6AWzgxCACDA3DtSiJ4ZE5ML-wYvpdljI3alJe_DARQ-RdPWEH5HwULPsbADUBcUezZbxhg_CSktPs8fyhks5Fj8fc_mUs0leG3pUJUepIBluyGneyCPKGjvg3_hyWshzBVA',
    metaLine: 'Bamenda Highlands, West · Listed 2 days ago',
    qualityScore: 84,
    hasForecast: true,
    buyersAlerted: 9,
    inquiriesCount: 2,
  ),
  FarmerListingItem(
    id: 'lst-2',
    title: 'Sweet Cassava · 350 kg',
    farmId: 'farm2',
    farmLabel: 'Mbouda Valley, West',
    pricePerKgXaf: 280,
    status: ListingStatus.active,
    ageOrder: 2,
    imageUrl:
        'https://lh3.googleusercontent.com/aida/ALJJyrCCAT0kgZabxPBZ2k3LSQkXVZz45hGoB-ZwNMV3E-mB9_quY9Hhvs4pfgIQz9rSTp82Uflm7TR2UjT_ffCFrhMzj9hTDpLtONhbPT2vCk5mo9ameGYhhpM3WCYEqzTLtOD_Gr0Vi3A1dVGbL2zE9M3o-O3FH_yhohjXDXluyrYMw1SNlnWF7GEHvu4b6YU7-YcrhiLb8qzyma74hfkYaYjdbNL_PMHDq39e7EV31p_MJNyNDpMA6NmzthruucG6aQ',
    metaLine: 'Mbouda Valley, West · Listed 5 days ago',
    qualityScore: 79,
    hasForecast: false,
    buyersAlerted: 5,
    inquiriesCount: 0,
  ),
  FarmerListingItem(
    id: 'lst-3',
    title: 'Plantain · 150 kg',
    farmId: 'farm1',
    farmLabel: 'Bamenda Highlands, West',
    pricePerKgXaf: 350,
    status: ListingStatus.draft,
    ageOrder: 3,
    metaLine: 'Bamenda Highlands, West · 350 XAF/kg',
  ),
  FarmerListingItem(
    id: 'lst-4',
    title: 'Roma Tomatoes · 180 kg',
    farmId: 'farm1',
    farmLabel: 'Bamenda Highlands, West',
    pricePerKgXaf: 440,
    status: ListingStatus.sold,
    ageOrder: 4,
    soldSummary: 'Sold Dec 8, 2026 · 440 XAF/kg · Quality 82',
    trustNote: 'Completed · Contributed to your 4.72 trust score',
  ),
];
