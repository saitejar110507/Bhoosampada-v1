import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

enum AppRoute {
  splash('/'),
  language('/language'),
  login('/login'),
  otp('/otp'),
  location('/location'),
  profileSetup('/profile-setup'),
  home('/home'),
  advisory('/advisory'),
  market('/market'),
  services('/services'),
  profile('/profile'),
  weatherDetail('/weather-detail'),
  advisoryDetail('/advisory-detail'),
  landRecords('/land-records'),
  schemes('/schemes'),
  schemeApply('/scheme-apply'),
  soil('/soil'),
  expert('/expert'),
  notifications('/notifications'),
  settings('/settings'),
  editProfile('/edit-profile'),
  support('/support');

  const AppRoute(this.path);

  final String path;

  String withQuery(Map<String, String> query) {
    if (query.isEmpty) return path;
    return Uri(path: path, queryParameters: query).toString();
  }
}

extension AppNavigation on BuildContext {
  void goRoute(AppRoute route) => go(route.path);

  Future<T?> pushRoute<T extends Object?>(AppRoute route) => push<T>(route.path);

  Future<T?> pushSchemeApply<T extends Object?>(String schemeName) {
    return push<T>(
      AppRoute.schemeApply.withQuery({'name': schemeName}),
    );
  }
}
