// Purpose: Fake data for the Record sale screen. The server will replace it.
class AcceptedBuyer {
  const AcceptedBuyer({required this.name, required this.organisation});

  final String name;
  final String organisation;
}

class SaleListing {
  const SaleListing({
    required this.cropName,
    required this.remainingKg,
    required this.pricePerKg,
    required this.qualityScore,
    required this.trustScore,
    required this.buyers,
  });

  final String cropName;
  final int remainingKg;
  final int pricePerKg; // XAF
  final int qualityScore; // out of 100
  final double trustScore; // out of 5
  final List<AcceptedBuyer> buyers;
}

const fakeSaleListing = SaleListing(
  cropName: 'Roma Tomatoes',
  remainingKg: 200,
  pricePerKg: 450,
  qualityScore: 84,
  trustScore: 4.72,
  buyers: [
    AcceptedBuyer(name: 'Claire Mballa', organisation: 'Douala Fresh Market'),
    AcceptedBuyer(name: "Samuel Eto'o", organisation: 'Yaoundé Central Co-op'),
  ],
);
