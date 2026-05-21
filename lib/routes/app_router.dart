import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';
import '../screens/advisory/advisory_detail_screen.dart';
import '../screens/common/notifications_screen.dart';
import '../screens/common/support_screen.dart';
import '../screens/home/weather_detail_screen.dart';
import '../screens/main/main_shell.dart';
import '../screens/onboarding/language_screen.dart';
import '../screens/onboarding/location_permission_screen.dart';
import '../screens/onboarding/login_screen.dart';
import '../screens/onboarding/otp_screen.dart';
import '../screens/onboarding/profile_setup_screen.dart';
import '../screens/onboarding/splash_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/profile/settings_screen.dart';
import '../screens/services/expert_chat_screen.dart';
import '../screens/services/land_records_screen.dart';
import '../screens/services/scheme_apply_screen.dart';
import '../screens/services/schemes_screen.dart';
import '../screens/services/soil_health_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoute.splash.path,
    routes: [
      GoRoute(
        path: AppRoute.splash.path,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoute.language.path,
        builder: (context, state) => const LanguageScreen(),
      ),
      GoRoute(
        path: AppRoute.login.path,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoute.otp.path,
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        path: AppRoute.location.path,
        builder: (context, state) => const LocationPermissionScreen(),
      ),
      GoRoute(
        path: AppRoute.profileSetup.path,
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: AppRoute.home.path,
        builder: (context, state) => const MainShell(tab: 0),
      ),
      GoRoute(
        path: AppRoute.advisory.path,
        builder: (context, state) => const MainShell(tab: 1),
      ),
      GoRoute(
        path: AppRoute.market.path,
        builder: (context, state) => const MainShell(tab: 2),
      ),
      GoRoute(
        path: AppRoute.services.path,
        builder: (context, state) => const MainShell(tab: 3),
      ),
      GoRoute(
        path: AppRoute.profile.path,
        builder: (context, state) => const MainShell(tab: 4),
      ),
      GoRoute(
        path: AppRoute.weatherDetail.path,
        builder: (context, state) => const WeatherDetailScreen(),
      ),
      GoRoute(
        path: AppRoute.advisoryDetail.path,
        builder: (context, state) => const AdvisoryDetailScreen(),
      ),
      GoRoute(
        path: AppRoute.landRecords.path,
        builder: (context, state) => const LandRecordsScreen(),
      ),
      GoRoute(
        path: AppRoute.schemes.path,
        builder: (context, state) => const SchemesScreen(),
      ),
      GoRoute(
        path: AppRoute.schemeApply.path,
        builder: (context, state) => SchemeApplyScreen(
          schemeName: state.uri.queryParameters['name'] ?? 'Government Scheme',
        ),
      ),
      GoRoute(
        path: AppRoute.soil.path,
        builder: (context, state) => const SoilHealthScreen(),
      ),
      GoRoute(
        path: AppRoute.expert.path,
        builder: (context, state) => const ExpertChatScreen(),
      ),
      GoRoute(
        path: AppRoute.notifications.path,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoute.settings.path,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoute.editProfile.path,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: AppRoute.support.path,
        builder: (context, state) => const SupportScreen(),
      ),
    ],
  );
});
