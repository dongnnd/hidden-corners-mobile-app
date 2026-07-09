import 'package:english_quotes_mobile_app/features/home/application/home_providers.dart';
import 'package:english_quotes_mobile_app/features/home/data/mock/home_mock_data.dart';
import 'package:english_quotes_mobile_app/features/home/domain/models/home_dashboard.dart';
import 'package:english_quotes_mobile_app/features/home/domain/repositories/home_repository.dart';
import 'package:english_quotes_mobile_app/features/home/presentation/pages/home_page.dart';
import 'package:english_quotes_mobile_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home dashboard renders continue playing card from mock data', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(430, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeRepositoryProvider.overrideWithValue(_InstantHomeRepository()),
        ],
        child: const MaterialApp(
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: HomePage(),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('Hidden Corners'), findsOneWidget);
    expect(find.text('Coffee Shop'), findsOneWidget);
    expect(find.text('Continue Playing'.toUpperCase()), findsOneWidget);
    expect(find.text('Today\'s Goal'), findsOneWidget);
    expect(find.text('Daily Challenge'), findsOneWidget);
    expect(find.text('Streak Reward'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Paris Bakery'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Paris Bakery'), findsOneWidget);
  });
}

class _InstantHomeRepository implements HomeRepository {
  @override
  Future<HomeDashboard> fetchDashboard() async => HomeMockData.dashboard;
}
