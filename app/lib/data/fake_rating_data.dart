// Purpose: Fake data for the Rate farmer screen. The server will replace it.
class SaleToRate {
  const SaleToRate({
    required this.farmerName,
    required this.cropName,
    required this.quantityKg,
    required this.amount,
    required this.saleDate,
  });

  final String farmerName;
  final String cropName;
  final int quantityKg;
  final int amount; // XAF
  final DateTime saleDate;
}

final fakeSaleToRate = SaleToRate(
  farmerName: 'Jean Mbarga',
  cropName: 'Roma Tomatoes',
  quantityKg: 120,
  amount: 54000,
  saleDate: DateTime.utc(2026, 12, 19),
);
