import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:vehicle_companion/main.dart';
import 'package:vehicle_companion/services/vehicle_data_service.dart';
import 'package:vehicle_companion/theme/app_theme.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Home dashboard renders luxury showcase, telemetry, and actions', (
    WidgetTester tester,
  ) async {
    final themeController = ThemeController();
    final service = MockVehicleDataService();
    addTearDown(service.dispose);

    await tester.pumpWidget(
      VehicleCompanionApp(
        themeController: themeController,
        vehicleDataService: service,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Vehicle Companion'), findsOneWidget);
    expect(find.text('Demo Vehicle'), findsWidgets);
    expect(find.text('Petrol'), findsWidgets);
    expect(find.text('Simulated Data'), findsOneWidget);
    expect(find.text('74%'), findsOneWidget);
    expect(find.text('12.6 V'), findsWidgets);
    expect(find.text('72 °C'), findsWidgets);

    expect(find.text('Vehicle Details'), findsWidgets);
    expect(find.text('Start Navigation'), findsOneWidget);
    expect(find.text('Theme Customization'), findsOneWidget);
    expect(find.text('Device Connection'), findsWidgets);
  });

  testWidgets('Bottom navigation switches between Home, Vehicle, Navigation, Settings', (
    WidgetTester tester,
  ) async {
    final themeController = ThemeController();
    final service = MockVehicleDataService();
    addTearDown(service.dispose);

    await tester.pumpWidget(
      VehicleCompanionApp(
        themeController: themeController,
        vehicleDataService: service,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Navigation'));
    await tester.pumpAndSettle();
    expect(find.text('Navigation Ready in Next Phase'), findsOneWidget);

    await tester.tap(find.text('Vehicle'));
    await tester.pumpAndSettle();
    expect(find.text('SPECIFICATIONS & TELEMETRY'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('COCKPIT THEME'), findsOneWidget);
  });

  testWidgets('Tapping Bluetooth badge toggles Connected state', (
    WidgetTester tester,
  ) async {
    final themeController = ThemeController();
    final service = MockVehicleDataService();
    addTearDown(service.dispose);

    await tester.pumpWidget(
      VehicleCompanionApp(
        themeController: themeController,
        vehicleDataService: service,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Disconnected').first);
    await tester.pumpAndSettle();

    expect(find.text('Connected'), findsWidgets);
    expect(find.text('42'), findsOneWidget);
  });

  testWidgets('Theme customization applies Midnight Black and persists', (
    WidgetTester tester,
  ) async {
    final themeController = ThemeController();
    final service = MockVehicleDataService();
    addTearDown(service.dispose);

    await tester.pumpWidget(
      VehicleCompanionApp(
        themeController: themeController,
        vehicleDataService: service,
      ),
    );
    await tester.pumpAndSettle();

    final themeAction = find.text('Theme Customization');
    await tester.ensureVisible(themeAction);
    await tester.tap(themeAction);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Midnight Black'));
    await tester.pumpAndSettle();

    expect(themeController.selectedTheme, AppThemeOption.midnightBlack);

    final reloaded = ThemeController();
    await reloaded.loadTheme();
    expect(reloaded.selectedTheme, AppThemeOption.midnightBlack);
  });
}
