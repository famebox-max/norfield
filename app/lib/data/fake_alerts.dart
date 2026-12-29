import '../models/harvest_alert.dart';

const fakeAlerts = <HarvestAlert>[
  HarvestAlert(
    crop: 'Roma Tomatoes',
    region: 'West Region',
    minQuality: 70,
    minTrust: 4.0,
    status: AlertStatus.triggered,
    dateLine: 'Registered Dec 1 · Triggered Dec 17',
    match: AlertMatch(
      window: 'Jan 1 – Jan 8',
      farmer: 'Jean Mbarga',
      town: 'Bamenda',
      quality: 84,
      confidence: 88,
      trust: '4.72',
    ),
  ),
  HarvestAlert(
    crop: 'Irish Potatoes',
    region: 'any',
    minQuality: 75,
    minTrust: 4.0,
    minQuantityKg: 100,
    status: AlertStatus.watching,
    dateLine: 'Registered Dec 10 · No forecast yet',
  ),
  HarvestAlert(
    crop: 'Sweet Cassava',
    region: 'West Region',
    minQuality: 70,
    status: AlertStatus.inactive,
    dateLine: 'Paused Dec 5',
  ),
];

const alertCrops = [
  'Roma Tomatoes',
  'Plantain',
  'Sweet Cassava',
  'Irish Potatoes',
];

const alertRegions = ['West Region', 'Centre Region', 'Littoral Region'];
