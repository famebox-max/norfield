  // Percentage achieved on each trust score factor. Weights (database design 7.1):
  // order completion 40%, on-time delivery 30%, buyer ratings 20%,
  // profile completeness 10%.
class Reading {
  const Reading(this.value, {required this.good});

  final String value;
  final bool good;
}

class Listing {
  const Listing({
    this.crop = 'Roma Tomatoes',
    this.category = 'vegetables',
    this.farmer = 'Jean Mbarga',
    this.town = 'Bamenda',
    this.availableKg = 200,
    this.pricePerKg = 450,
    this.listedDaysAgo = 2,
    this.quality = 84,
    this.trust = '4.72',
    this.trend = const [76, 78, 79, 80, 81, 82, 84],
    this.hasForecast = true,
    this.window = 'Jan 1 – Jan 8, 2027',
    this.confidence = 88,
  });

  final String crop;
  final String category;
  final String farmer;
  final String town;
  final int availableKg;
  final int pricePerKg; // XAF
  final int listedDaysAgo;
  final int quality;
  final String trust;
  final List<int> trend;
  final bool hasForecast;
  final String window;
  final int confidence;

  final region = 'West Region';
  final minOrderKg = 20;
  final updatedMinutesAgo = 30;
  final soil = const Reading('64%', good: true);
  final temperature = const Reading('24°C', good: true);
  final humidity = const Reading('72%', good: true);
  final sunlight = const Reading('78%', good: false);
  final daysLeft = 12;
  final logs = 56;
  final buyersAlerted = 9;
  final forecastDays = 28;
  final sales = 14;
  final memberSince = 'Jan 2026';
  // Percentages of the trust score, with the weights shown in the design.
  final completion = 96;
  final onTime = 92;
  final ratings = 94;
  final profile = 100;
}

const fakeListing = Listing();
const fakeListings = [
  fakeListing,
  Listing(
    crop: 'Plantain',
    category: 'fruits',
    farmer: 'Pauline Ngo',
    town: 'Bafoussam',
    availableKg: 150,
    pricePerKg: 350,
    listedDaysAgo: 1,
    quality: 86,
    trust: '4.85',
    trend: [80, 81, 83, 84, 86],
    window: 'Jan 4 – Jan 10, 2027',
    confidence: 84,
  ),
  Listing(
    crop: 'Sweet Cassava',
    category: 'roots',
    town: 'Mbouda',
    availableKg: 350,
    pricePerKg: 280,
    listedDaysAgo: 5,
    quality: 79,
    trend: [74, 75, 77, 78, 79],
    hasForecast: false,
  ),
];