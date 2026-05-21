import 'package:flutter/material.dart';

import '../models/app_models.dart';

class MockData {
  static const profile = FarmerProfile(
    name: 'K. Mohit',
    mobile: '+91 9876543210',
    location: 'Hyderabad, Telangana',
    landSize: 2.5,
    soilType: 'Black Cotton Soil',
    crops: ['Paddy', 'Cotton', 'Pulses'],
  );

  static WeatherReport weather() => WeatherReport(
    location: 'Hyderabad, Telangana',
    temperature: 32,
    condition: 'Partly Cloudy',
    humidity: 55,
    windSpeed: 12,
    rainfallChance: 20,
    lastUpdated: DateTime(2026, 5, 21, 10, 30),
    forecast: const [
      ForecastDay(
        day: 'Today',
        high: 32,
        low: 24,
        rainChance: 20,
        icon: Icons.wb_cloudy_outlined,
      ),
      ForecastDay(
        day: 'Fri',
        high: 33,
        low: 25,
        rainChance: 10,
        icon: Icons.wb_sunny_outlined,
      ),
      ForecastDay(
        day: 'Sat',
        high: 30,
        low: 23,
        rainChance: 45,
        icon: Icons.thunderstorm_outlined,
      ),
      ForecastDay(
        day: 'Sun',
        high: 29,
        low: 22,
        rainChance: 60,
        icon: Icons.water_drop_outlined,
      ),
      ForecastDay(
        day: 'Mon',
        high: 31,
        low: 23,
        rainChance: 15,
        icon: Icons.wb_sunny_outlined,
      ),
    ],
  );

  static const advisories = [
    AdvisoryItem(
      title: 'Paddy Sowing Window',
      subtitle: 'Suitable for current soil and climate',
      detail:
          'Sow paddy within the next 3 days. Apply basal fertilizer after field leveling.',
      status: 'Recommended',
      icon: Icons.eco_outlined,
    ),
    AdvisoryItem(
      title: 'Rainfall Precaution',
      subtitle: 'Heavy rainfall expected in 48 hours',
      detail: 'Delay sowing in low-lying fields and clear drainage channels.',
      status: 'Action Required',
      icon: Icons.warning_amber_outlined,
    ),
    AdvisoryItem(
      title: 'Pest Monitoring',
      subtitle: 'Stem borer risk is moderate',
      detail:
          'Inspect tillering paddy twice weekly and contact KVK if symptoms appear.',
      status: 'Monitor',
      icon: Icons.bug_report_outlined,
    ),
  ];

  static const calendar = [
    CalendarActivity(
      period: '1-5 Jun',
      title: 'Land Preparation',
      description: 'Plough and level the field. Maintain drainage channels.',
    ),
    CalendarActivity(
      period: '6-10 Jun',
      title: 'Seed Selection',
      description: 'Use certified seed and treat seed before sowing.',
    ),
    CalendarActivity(
      period: '11-20 Jun',
      title: 'Sowing',
      description: 'Sow paddy in wet soil within the recommended window.',
    ),
    CalendarActivity(
      period: '21-30 Jun',
      title: 'Fertilisation',
      description: 'Apply recommended dose based on soil health card.',
    ),
  ];

  static const marketPrices = [
    MarketPrice(
      market: 'Erragadda',
      crop: 'Paddy',
      variety: 'Sona',
      minPrice: 1850,
      maxPrice: 1920,
      modalPrice: 1890,
      changePercent: 1.8,
    ),
    MarketPrice(
      market: 'Moinabad',
      crop: 'Paddy',
      variety: 'Sona',
      minPrice: 1840,
      maxPrice: 1910,
      modalPrice: 1880,
      changePercent: 1.2,
    ),
    MarketPrice(
      market: 'Shamshabad',
      crop: 'Paddy',
      variety: 'Sona',
      minPrice: 1860,
      maxPrice: 1930,
      modalPrice: 1900,
      changePercent: 2.1,
    ),
    MarketPrice(
      market: 'Mahbubnagar',
      crop: 'Cotton',
      variety: 'BT Cotton',
      minPrice: 6420,
      maxPrice: 6710,
      modalPrice: 6550,
      changePercent: -0.7,
    ),
  ];

  static const schemes = [
    Scheme(
      name: 'PM-KISAN Samman Nidhi',
      department: 'Ministry of Agriculture & Farmers Welfare',
      description:
          'Income support of Rs. 6,000 per year for eligible farmer families.',
      eligibility: 'Small and marginal farmer families with cultivable land.',
      documents: ['Aadhaar Number', 'Bank Account', 'Land Record'],
      isEligible: true,
    ),
    Scheme(
      name: 'PM Fasal Bima Yojana',
      department: 'Ministry of Agriculture & Farmers Welfare',
      description: 'Crop insurance support against notified natural risks.',
      eligibility: 'Farmers growing notified crops in notified areas.',
      documents: ['Aadhaar Number', 'Land Record', 'Sowing Certificate'],
      isEligible: true,
    ),
    Scheme(
      name: 'Soil Health Card Scheme',
      department: 'Department of Agriculture',
      description:
          'Soil testing and nutrient advisory for better crop planning.',
      eligibility: 'All farmers with land parcel details.',
      documents: ['Land Record', 'Mobile Number'],
      isEligible: true,
    ),
    Scheme(
      name: 'Kisan Credit Card',
      department: 'Department of Financial Services',
      description: 'Credit access for crop production and farm operations.',
      eligibility: 'Farmers with verified cultivation records.',
      documents: ['Identity Proof', 'Bank Account', 'Land Record'],
      isEligible: false,
    ),
  ];

  static const landRecord = LandRecord(
    owner: 'K. Mohit',
    surveyNumber: '123/ABC',
    extent: '2.50 Acres',
    soilType: 'Black Cotton Soil',
    village: 'Ibrahimpatnam',
    mandal: 'Ibrahimpatnam',
    district: 'Ranga Reddy',
    mutationStatus: 'Completed',
  );

  static const nutrients = [
    SoilNutrient(
      name: 'Nitrogen (N)',
      value: '210',
      unit: 'kg/ha',
      status: 'Medium',
    ),
    SoilNutrient(
      name: 'Phosphorus (P)',
      value: '18',
      unit: 'kg/ha',
      status: 'Low',
    ),
    SoilNutrient(
      name: 'Potassium (K)',
      value: '280',
      unit: 'kg/ha',
      status: 'High',
    ),
    SoilNutrient(
      name: 'Organic Carbon',
      value: '0.62',
      unit: '%',
      status: 'Medium',
    ),
  ];

  static const notifications = [
    AppNotification(
      title: 'Weather Alert',
      message: 'Heavy rainfall expected in your area within 48 hours.',
      category: 'Weather',
      time: '10 min ago',
      icon: Icons.warning_amber_outlined,
    ),
    AppNotification(
      title: 'Scheme Update',
      message: 'PMFBY enrolment window opens from 15 Oct 2026.',
      category: 'Scheme',
      time: '2 hours ago',
      icon: Icons.account_balance_outlined,
    ),
    AppNotification(
      title: 'Market Update',
      message: 'Paddy modal price increased by Rs. 60 today.',
      category: 'Market',
      time: 'Yesterday',
      icon: Icons.trending_up_outlined,
    ),
  ];
}
