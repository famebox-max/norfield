class FarmOption {
  const FarmOption({
    required this.id,
    required this.name,
    required this.qualityScore,
    required this.trustScore,
    required this.qualityUpdatedLabel,
    required this.salesCount,
    required this.forecastSummary,
  });

  final String id;
  final String name;
  final int qualityScore;
  final double trustScore;
  final String qualityUpdatedLabel;
  final int salesCount;
  final String forecastSummary;
}

class ListingDraft {
  const ListingDraft({
    this.id,
    required this.cropType,
    required this.farmId,
    required this.quantityKg,
    required this.availableFrom,
    required this.description,
    required this.pricePerKgXaf,
    required this.minOrderKg,
    this.isPublished = false,
  });

  final String? id;
  final String cropType;
  final String farmId;
  final double quantityKg;
  final DateTime availableFrom;
  final String description;
  final int pricePerKgXaf;
  final int minOrderKg;
  final bool isPublished;
}

abstract final class FakeListingFormData {
  static const List<String> cropTypes = [
    'Roma Tomatoes',
    'Sweet Cassava',
    'Plantain',
    'Maize',
  ];

  static const List<FarmOption> farms = [
    FarmOption(
      id: 'farm-bamenda',
      name: 'Bamenda Highlands Farm',
      qualityScore: 84,
      trustScore: 4.72,
      qualityUpdatedLabel: 'Updated 30 mins ago',
      salesCount: 14,
      forecastSummary: '28-day harvest forecast (Jan 1 - Jan 8, 88% conf.) will be linked automatically.',
    ),
    FarmOption(
      id: 'farm-mbouda',
      name: 'Mbouda Valley Plot',
      qualityScore: 79,
      trustScore: 4.55,
      qualityUpdatedLabel: 'Updated 2 hours ago',
      salesCount: 9,
      forecastSummary: '28-day harvest forecast (Jan 3 - Jan 10, 82% conf.) will be linked automatically.',
    ),
  ];

  static final ListingDraft initialNewDraft = ListingDraft(
    cropType: cropTypes.first,
    farmId: farms.first.id,
    quantityKg: 200,
    availableFrom: DateTime(2027, 1, 1),
    description:
        'Freshly harvested Roma tomatoes, sorted and packed in 25 kg crates for wholesale buyers.',
    pricePerKgXaf: 450,
    minOrderKg: 25,
  );

  static final ListingDraft existingEditDraft = ListingDraft(
    id: '#LST-104',
    cropType: 'Roma Tomatoes',
    farmId: 'farm-bamenda',
    quantityKg: 200,
    availableFrom: DateTime(2027, 1, 1),
    description:
        'Freshly harvested Roma tomatoes, sorted and packed in 25 kg crates for wholesale buyers.',
    pricePerKgXaf: 450,
    minOrderKg: 25,
    isPublished: true,
  );
}
