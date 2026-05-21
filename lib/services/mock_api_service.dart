import '../data/mock_data.dart';
import '../models/app_models.dart';

class MockApiService {
  Future<T> _delayed<T>(T value, {int milliseconds = 650}) async {
    await Future<void>.delayed(Duration(milliseconds: milliseconds));
    return value;
  }

  Future<FarmerProfile> fetchProfile() => _delayed(MockData.profile);

  Future<WeatherReport> fetchWeather() => _delayed(MockData.weather());

  Future<List<AdvisoryItem>> fetchAdvisories() => _delayed(MockData.advisories);

  Future<List<CalendarActivity>> fetchCalendar() => _delayed(MockData.calendar);

  Future<List<MarketPrice>> fetchMarketPrices() =>
      _delayed(MockData.marketPrices);

  Future<List<Scheme>> fetchSchemes() => _delayed(MockData.schemes);

  Future<LandRecord> fetchLandRecord(String surveyNumber) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (surveyNumber.trim().isEmpty) {
      throw StateError('Please enter a valid survey number.');
    }
    return MockData.landRecord;
  }

  Future<List<SoilNutrient>> fetchSoilNutrients() =>
      _delayed(MockData.nutrients);

  Future<List<AppNotification>> fetchNotifications() =>
      _delayed(MockData.notifications);
}
