import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:vehicle_companion/screens/main_shell_screen.dart';
import 'package:vehicle_companion/services/vehicle_data_service.dart';
import 'package:vehicle_companion/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

  final themeController = ThemeController();
  await themeController.loadTheme();

  final vehicleDataService = MockVehicleDataService();

  runApp(
    VehicleCompanionApp(
      themeController: themeController,
      vehicleDataService: vehicleDataService,
    ),
  );
}

class VehicleCompanionApp extends StatelessWidget {
  const VehicleCompanionApp({
    super.key,
    required this.themeController,
    required this.vehicleDataService,
  });

  final ThemeController themeController;
  final VehicleDataService vehicleDataService;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) {
        return MaterialApp(
          title: 'Vehicle Companion',
          debugShowCheckedModeBanner: false,
          theme: themeController.themeData,
          home: MainShellScreen(
            vehicleDataService: vehicleDataService,
            themeController: themeController,
          ),
        );
      },
    );
  }
}
