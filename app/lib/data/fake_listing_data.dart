// Purpose: Fake data for the Listing detail screen. The server will replace it.
class Reading {
  const Reading(this.value, {required this.good});

  final String value;
  final bool good;
}

class Listing {
  const Listing();

  final crop = 'Roma Tomatoes';
  final farmer = 'Jean Mbarga';
  final town = 'Bamenda';
  final region = 'West Region';
  final availableKg = 200;
  final minOrderKg = 20;
  final pricePerKg = 450; // XAF
  final listedDaysAgo = 2;
  final quality = 84;
  final updatedMinutesAgo = 30;
  final soil = const Reading('64%', good: true);
  final temperature = const Reading('24°C', good: true);
  final humidity = const Reading('72%', good: true);
  final sunlight = const Reading('78%', good: false);
  final trend = const [76, 78, 79, 80, 81, 82, 84];
  final window = 'Jan 1 – Jan 8, 2027';
  final confidence = 88;
  final daysLeft = 12;
  final logs = 56;
  final buyersAlerted = 9;
  final forecastDays = 28;
  final trust = '4.72';
  final sales = 14;
  final memberSince = 'Jan 2026';
  // Percentages of the trust score, with the weights shown in the design.
  final completion = 96;
  final onTime = 92;
  final ratings = 94;
  final profile = 100;
}

const fakeListing = Listing();