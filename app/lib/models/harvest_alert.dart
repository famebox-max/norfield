// Purpose: Data for one harvest alert.
enum AlertStatus { triggered, watching, inactive }

/// The forecast that triggered an alert.
class AlertMatch {
  const AlertMatch({
    required this.window,
    required this.farmer,
    required this.town,
    required this.quality,
    required this.confidence,
    required this.trust,
  });

  final String window;
  final String farmer;
  final String town;
  final int quality;
  final int confidence;
  final String trust; // the farmer's trust score
}

class HarvestAlert {
  const HarvestAlert({
    required this.crop,
    required this.region,
    this.minQuality,
    required this.status,
    required this.dateLine,
    this.minTrust,
    this.minQuantityKg,
    this.match,
  });

  final String crop;
  final String region;
  final int? minQuality; // null means any quality
  final AlertStatus status;
  final String dateLine; // Real dates can replace this later.
  final double? minTrust; // null means any trust
  final int? minQuantityKg; // null means any quantity
  final AlertMatch? match; // null means no forecast yet
}
