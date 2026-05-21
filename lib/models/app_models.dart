import 'package:flutter/material.dart';

class FarmerProfile {
  const FarmerProfile({
    required this.name,
    required this.mobile,
    required this.location,
    required this.landSize,
    required this.soilType,
    required this.crops,
  });

  final String name;
  final String mobile;
  final String location;
  final double landSize;
  final String soilType;
  final List<String> crops;
}

class WeatherReport {
  const WeatherReport({
    required this.location,
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windSpeed,
    required this.rainfallChance,
    required this.lastUpdated,
    required this.forecast,
  });

  final String location;
  final int temperature;
  final String condition;
  final int humidity;
  final int windSpeed;
  final int rainfallChance;
  final DateTime lastUpdated;
  final List<ForecastDay> forecast;
}

class ForecastDay {
  const ForecastDay({
    required this.day,
    required this.high,
    required this.low,
    required this.rainChance,
    required this.icon,
  });

  final String day;
  final int high;
  final int low;
  final int rainChance;
  final IconData icon;
}

class AdvisoryItem {
  const AdvisoryItem({
    required this.title,
    required this.subtitle,
    required this.detail,
    required this.status,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String detail;
  final String status;
  final IconData icon;
}

class CalendarActivity {
  const CalendarActivity({
    required this.period,
    required this.title,
    required this.description,
  });

  final String period;
  final String title;
  final String description;
}

class MarketPrice {
  const MarketPrice({
    required this.market,
    required this.crop,
    required this.variety,
    required this.minPrice,
    required this.maxPrice,
    required this.modalPrice,
    required this.changePercent,
  });

  final String market;
  final String crop;
  final String variety;
  final int minPrice;
  final int maxPrice;
  final int modalPrice;
  final double changePercent;
}

class Scheme {
  const Scheme({
    required this.name,
    required this.department,
    required this.description,
    required this.eligibility,
    required this.documents,
    required this.isEligible,
  });

  final String name;
  final String department;
  final String description;
  final String eligibility;
  final List<String> documents;
  final bool isEligible;
}

class LandRecord {
  const LandRecord({
    required this.owner,
    required this.surveyNumber,
    required this.extent,
    required this.soilType,
    required this.village,
    required this.mandal,
    required this.district,
    required this.mutationStatus,
  });

  final String owner;
  final String surveyNumber;
  final String extent;
  final String soilType;
  final String village;
  final String mandal;
  final String district;
  final String mutationStatus;
}

class SoilNutrient {
  const SoilNutrient({
    required this.name,
    required this.value,
    required this.unit,
    required this.status,
  });

  final String name;
  final String value;
  final String unit;
  final String status;
}

class AppNotification {
  const AppNotification({
    required this.title,
    required this.message,
    required this.category,
    required this.time,
    required this.icon,
  });

  final String title;
  final String message;
  final String category;
  final String time;
  final IconData icon;
}

class ChatMessage {
  const ChatMessage({
    required this.text,
    required this.isUser,
    required this.time,
  });

  final String text;
  final bool isUser;
  final String time;
}
