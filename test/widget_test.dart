import 'package:bhoosampada/app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.single.physicalSize = const Size(430, 932);
    binding.platformDispatcher.views.single.devicePixelRatio = 1;
  });

  tearDown(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.single.resetPhysicalSize();
    binding.platformDispatcher.views.single.resetDevicePixelRatio();
  });

  testWidgets('BHOOSAMPADA boots and reaches onboarding', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: BhoosampadaApp()));

    expect(find.text('BHOOSAMPADA'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();

    expect(find.text('Choose Language'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('onboarding can navigate to login', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: BhoosampadaApp()));
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Farmer Login'), findsWidgets);
    expect(find.text('Send OTP'), findsOneWidget);
  });
}
