import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_models.dart';
import '../repositories/app_repository.dart';
import '../services/mock_api_service.dart';

final mockApiServiceProvider = Provider<MockApiService>(
  (ref) => MockApiService(),
);

final appRepositoryProvider = Provider<AppRepository>(
  (ref) => AppRepository(ref.watch(mockApiServiceProvider)),
);

final profileProvider = FutureProvider<FarmerProfile>(
  (ref) => ref.watch(appRepositoryProvider).profile(),
);

final weatherProvider = FutureProvider<WeatherReport>(
  (ref) => ref.watch(appRepositoryProvider).weather(),
);

final advisoriesProvider = FutureProvider<List<AdvisoryItem>>(
  (ref) => ref.watch(appRepositoryProvider).advisories(),
);

final calendarProvider = FutureProvider<List<CalendarActivity>>(
  (ref) => ref.watch(appRepositoryProvider).calendar(),
);

final marketProvider = FutureProvider<List<MarketPrice>>(
  (ref) => ref.watch(appRepositoryProvider).marketPrices(),
);

final schemesProvider = FutureProvider<List<Scheme>>(
  (ref) => ref.watch(appRepositoryProvider).schemes(),
);

final soilProvider = FutureProvider<List<SoilNutrient>>(
  (ref) => ref.watch(appRepositoryProvider).soilNutrients(),
);

final notificationsProvider = FutureProvider<List<AppNotification>>(
  (ref) => ref.watch(appRepositoryProvider).notifications(),
);

final chatMessagesProvider =
    NotifierProvider<ChatMessagesNotifier, List<ChatMessage>>(
      ChatMessagesNotifier.new,
    );

class ChatMessagesNotifier extends Notifier<List<ChatMessage>> {
  @override
  List<ChatMessage> build() => const [
    ChatMessage(
      text: 'Welcome to BHOOSAMPADA Expert Advisory. How can I help you today?',
      isUser: false,
      time: '10:30 AM',
    ),
  ];

  void send(String text) {
    if (text.trim().isEmpty) return;
    state = [
      ...state,
      ChatMessage(text: text.trim(), isUser: true, time: '10:31 AM'),
      const ChatMessage(
        text:
            'Based on your profile, please monitor the field for moisture stress and follow the current crop advisory. A KVK expert can review this query if required.',
        isUser: false,
        time: '10:32 AM',
      ),
    ];
  }
}
