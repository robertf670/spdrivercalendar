import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spdrivercalendar/core/services/cache_service.dart';
import 'package:spdrivercalendar/features/settings/widgets/app_bar_color_settings.dart';
import 'package:spdrivercalendar/theme/app_bar_color.dart';
import 'package:spdrivercalendar/theme/app_theme.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppBarColorChoice.selected.value = const AppBarColorSelection();
  });

  tearDown(CacheService().clear);

  testWidgets('shows app bar colours on a narrow screen', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme(),
        home: const MediaQuery(
          data: MediaQueryData(size: Size(320, 640)),
          child: Scaffold(body: AppBarColorSettings()),
        ),
      ),
    );

    expect(find.text('App bar'), findsOneWidget);
    expect(find.text('The colour of the bar while dark mode is off.'), findsOneWidget);
    expect(find.text('Dark'), findsNothing);
    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(
      find.byKey(ValueKey('Light-${const Color(0xFFEF6C00).toARGB32()}')),
    );
    await tester.pumpAndSettle();

    expect(
      AppBarColorChoice.selected.value.light,
      const Color(0xFFEF6C00).toARGB32(),
    );
    expect(AppBarColorChoice.selected.value.dark, isNull);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byIcon(Icons.colorize));
    await tester.pumpAndSettle();
    expect(find.text('App bar colour'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    CacheService().clear();
  });
}
