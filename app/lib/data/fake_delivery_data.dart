// Purpose: Fake data for the Record delivery screen. The server will replace it.
class CompletedSale {
  const CompletedSale({
    required this.cropName,
    required this.quantityKg,
    required this.buyerName,
    required this.amount,
    required this.saleDate,
    required this.expectedDelivery,
  });

  final String cropName;
  final int quantityKg;
  final String buyerName;
  final int amount; // XAF
  final DateTime saleDate;
  final DateTime expectedDelivery;
}

final fakeCompletedSale = CompletedSale(
  cropName: 'Roma Tomatoes',
  quantityKg: 120,
  buyerName: 'Claire Mballa',
  amount: 54000,
  saleDate: DateTime.utc(2026, 12, 19),
  expectedDelivery: DateTime.utc(2026, 12, 20),
);
