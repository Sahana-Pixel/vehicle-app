# Vehicle Companion

A modern, luxury automotive mobile application built with **Flutter** and **Dart**, inspired by Porsche digital cockpit, Mercedes-Benz MBUX, and BMW ConnectedDrive.

> **Current Phase (Phase 1):** Premium Home Dashboard, bottom navigation, persistent cockpit themes, and simulated vehicle telemetry with a BLE-ready service architecture.

---

## Features

- **Luxury Automotive Dark UI:** Glass-like surfaces, subtle ambient lighting, tabular digital readouts, and smooth micro-animations.
- **Cockpit Home Dashboard:**
  - Time-aware greeting, **Vehicle Companion** branding, tappable Bluetooth status indicator (`Connected` / `Disconnected`), and settings shortcut.
  - **Vehicle Showcase:** Custom-illustrated sports coupe with ambient spotlight, model (`Demo Vehicle`), powertrain (`Petrol`), and live status.
  - **Live Vehicle Telemetry (Simulated):** Digital speedometer (`km/h`), circular arc fuel gauge (`%`), battery voltage (`V`), and engine temperature (`°C`), clearly labeled as `Simulated Data`.
  - **Quick Actions:** Vehicle Details, Start Navigation, Theme Customization, and Device Connection.
- **3 Persistent Luxury Themes:**
  - **Ocean Blue** — Deep navy with electric-blue accents.
  - **Midnight Black** — Black & graphite with silver accents.
  - **Eco Green** — Dark forest green with emerald accents.
  - Saved locally using `shared_preferences` so the selected theme persists across restarts.
- **Bottom Navigation:** `Home`, `Vehicle`, `Navigation`, and `Settings`.

---

## Project Architecture

```text
lib/
├── main.dart                                # App entry point, ThemeController & service initialization
├── models/
│   └── vehicle_data.dart                    # ConnectionStatus, VehicleInfo, VehicleTelemetry, VehicleSnapshot
├── services/
│   └── vehicle_data_service.dart            # Abstract VehicleDataService (BLE-ready) + MockVehicleDataService
├── theme/
│   └── app_theme.dart                       # Ocean Blue, Midnight Black, Eco Green themes & persistence
├── widgets/
│   ├── app_header.dart                      # Top branding, greeting, Bluetooth badge, settings button
│   ├── automotive_scaffold_background.dart  # Shared dark luxury gradient background
│   ├── live_telemetry_section.dart          # Speedometer, circular fuel gauge, battery & engine temp cards
│   ├── luxury_glass_card.dart               # Reusable glass-surface container with subtle border & glow
│   ├── quick_actions_grid.dart              # 2x2 quick actions grid
│   ├── theme_selector_card.dart             # Interactive theme preview/selection cards
│   └── vehicle_info_card.dart               # Vehicle showcase card with custom coupe illustration
└── screens/
    ├── main_shell_screen.dart               # Bottom navigation shell (Home, Vehicle, Navigation, Settings)
    ├── home_screen.dart                     # Primary dashboard screen
    ├── vehicle_details_screen.dart          # Vehicle specifications & sensor summary
    ├── navigation_placeholder_screen.dart   # Navigation placeholder (next phase)
    ├── theme_customization_screen.dart      # Live cockpit theme preview & selector
    ├── device_connection_screen.dart        # BLE-ready connection status & simulated link toggle
    └── settings_screen.dart                 # Preferences & hardware connectivity
```

---

## Connecting with Hardware (Raspberry Pi & Vehicle Components)

The app is architected around the `VehicleDataService` interface (`lib/services/vehicle_data_service.dart`) so hardware communication can be plugged in later without rewriting any UI components.

### 1. Recommended Hardware Components
- **On-board Compute:** Raspberry Pi (e.g., Raspberry Pi 4, Pi 5, or Pi Zero 2 W with built-in Bluetooth Low Energy).
- **Vehicle Data Interface (choose based on your vehicle/bench setup):**
  - **OBD-II / CAN Bus:** ELM327 Bluetooth/USB adapter or a CAN Bus HAT (e.g., MCP2515) connected to the vehicle's OBD-II port to read **speed**, **engine coolant temperature**, **fuel level**, and **battery voltage**.
  - **Direct Bench Sensors (for prototyping without a car):**
    - Potentiometer + ADC (e.g., ADS1115) for simulated fuel level / speed.
    - Voltage divider circuit for safely measuring 12V battery voltage.
    - Temperature sensor (e.g., DS18B20 or thermistor + ADC) for engine temperature.
- **Power & Protection:** 12V-to-5V automotive buck converter (with ignition/fuse protection) to power the Raspberry Pi safely.
- **Mobile Device:** Android smartphone with Bluetooth enabled.

### 2. Raspberry Pi BLE Peripheral Setup (Future Phase)
1. Enable Bluetooth on the Raspberry Pi and configure it as a **BLE GATT Server** (e.g., using Python `bluezero` or `bless` / BlueZ D-Bus API).
2. Expose a custom **Vehicle Telemetry GATT Service** with notify/read characteristics for:
   - Speed (`km/h`)
   - Fuel Level (`%`)
   - Battery Voltage (`V`)
   - Engine Temperature (`°C`)
   - Vehicle / Connection Status
3. Continuously read values from OBD-II/CAN or bench sensors on the Pi and broadcast updates over BLE notifications.

### 3. Flutter App BLE Integration (Future Phase)
1. Add a Flutter BLE package (such as `flutter_blue_plus`) to `pubspec.yaml`.
2. Add Bluetooth runtime permissions (`BLUETOOTH_SCAN`, `BLUETOOTH_CONNECT`, `ACCESS_FINE_LOCATION` for older Android versions) in `android/app/src/main/AndroidManifest.xml`.
3. Create `BleVehicleDataService implements VehicleDataService` in `lib/services/` that scans for the Raspberry Pi GATT service, subscribes to telemetry characteristics, and emits `VehicleSnapshot` updates on `vehicleStream`.
4. Swap `MockVehicleDataService()` for `BleVehicleDataService()` in `lib/main.dart`.

### 4. Testing Without Hardware (Current Setup)
- The app runs out of the box using `MockVehicleDataService`.
- Tap the **Disconnected / Connected** Bluetooth pill in the top header—or open **Device Connection**—to toggle between simulated parked (`0 km/h`, `12.6 V`, `72 °C`) and active (`42 km/h`, `13.8 V`, `88 °C`) states.

---

## Setup on Another Laptop

### Prerequisites
- **Git**
- **Flutter SDK** (3.35.x or newer, Dart 3.9+)
- **Android Studio** (with Android SDK & Platform-Tools) or **VS Code** with Flutter/Dart extensions
- An **Android phone** with USB debugging enabled (or an Android Emulator)

### Steps
1. **Clone the repository:**
   ```bash
   git clone https://github.com/Sahana-Pixel/vehicle-app.git
   cd vehicle-app
   ```

2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

3. **Verify your Flutter & Android environment:**
   ```bash
   flutter doctor
   ```
   Ensure Flutter and the Android toolchain show `[✓]`.

4. **Connect your Android phone:**
   - Enable **Developer options** → **USB debugging** on your Android phone.
   - Connect via a data-capable USB cable and accept the **Allow USB debugging?** prompt.
   - Confirm the device is detected:
     ```bash
     flutter devices
     ```

5. **Run the application:**
   ```bash
   flutter run
   ```

6. **Run static analysis and tests:**
   ```bash
   flutter analyze
   flutter test
   ```

---

## Troubleshooting

- **Device not listed in `flutter devices`:**
  - Try a different USB cable (some cables are charge-only).
  - Switch USB mode on the phone to **File Transfer / MTP**.
  - Check `adb devices` (located in `<Android SDK>/platform-tools/adb`).
- **Build or dependency errors after cloning:**
  - Run `flutter clean && flutter pub get` and re-run `flutter run`.
