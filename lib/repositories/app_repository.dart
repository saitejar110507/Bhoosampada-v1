import '../models/app_models.dart';
import '../services/mock_api_service.dart';

class AppRepository {
  AppRepository(this._api);

  final MockApiService _api;

  Future<FarmerProfile> profile() => _api.fetchProfile();
  Future<WeatherReport> weather() => _api.fetchWeather();
  Future<List<AdvisoryItem>> advisories() => _api.fetchAdvisories();
  Future<List<CalendarActivity>> calendar() => _api.fetchCalendar();
  Future<List<MarketPrice>> marketPrices() => _api.fetchMarketPrices();
  Future<List<Scheme>> schemes() => _api.fetchSchemes();
  Future<LandRecord> landRecord(String surveyNumber) =>
      _api.fetchLandRecord(surveyNumber);
  Future<List<SoilNutrient>> soilNutrients() => _api.fetchSoilNutrients();
  Future<List<AppNotification>> notifications() => _api.fetchNotifications();
}
