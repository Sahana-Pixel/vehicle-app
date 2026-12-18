import 'dart:async';

import 'package:vehicle_companion/models/vehicle_data.dart';

/// Abstraction for vehicle telemetry and connection management.
///
/// A future BLE implementation (e.g., communicating with a Raspberry Pi)
/// can implement this interface without changing any UI code.
abstract class VehicleDataService {
  /// Broadcast stream of vehicle state updates.
  Stream<VehicleSnapshot> get vehicleStream;

  /// Latest known vehicle state.
  VehicleSnapshot get currentSnapshot;

  /// Initiates a connection to the vehicle data source.
  Future<void> connect();

  /// Disconnects from the vehicle data source.
  Future<void> disconnect();

  /// Releases any underlying timers or stream resources.
  void dispose();
}

/// Mock implementation providing realistic simulated vehicle telemetry.
class MockVehicleDataService implements VehicleDataService {
  MockVehicleDataService({
    ConnectionStatus initialConnection = ConnectionStatus.disconnected,
  }) : _currentSnapshot = VehicleSnapshot(
          connectionStatus: initialConnection,
          vehicleInfo: VehicleInfo(
            model: 'Demo Vehicle',
            fuelType: 'Petrol',
            status: initialConnection.isConnected
                ? VehicleStatus.ready
                : VehicleStatus.parked,
          ),
          telemetry: VehicleTelemetry(
            fuelLevelPercent: 74.0,
            batteryVoltage: 12.6,
            speedKmh: initialConnection.isConnected ? 42.0 : 0.0,
            engineTempCelsius: initialConnection.isConnected ? 88.0 : 72.0,
            isSimulated: true,
          ),
        );

  final StreamController<VehicleSnapshot> _controller =
      StreamController<VehicleSnapshot>.broadcast();

  VehicleSnapshot _currentSnapshot;

  @override
  Stream<VehicleSnapshot> get vehicleStream => _controller.stream;

  @override
  VehicleSnapshot get currentSnapshot => _currentSnapshot;

  @override
  Future<void> connect() async {
    _emit(
      _currentSnapshot.copyWith(
        connectionStatus: ConnectionStatus.connected,
        vehicleInfo: _currentSnapshot.vehicleInfo.copyWith(
          status: VehicleStatus.ready,
        ),
        telemetry: _currentSnapshot.telemetry.copyWith(
          speedKmh: 42.0,
          batteryVoltage: 13.8,
          engineTempCelsius: 88.0,
          isSimulated: true,
        ),
      ),
    );
  }

  @override
  Future<void> disconnect() async {
    _emit(
      _currentSnapshot.copyWith(
        connectionStatus: ConnectionStatus.disconnected,
        vehicleInfo: _currentSnapshot.vehicleInfo.copyWith(
          status: VehicleStatus.parked,
        ),
        telemetry: _currentSnapshot.telemetry.copyWith(
          speedKmh: 0.0,
          batteryVoltage: 12.6,
          engineTempCelsius: 72.0,
          isSimulated: true,
        ),
      ),
    );
  }

  void _emit(VehicleSnapshot snapshot) {
    _currentSnapshot = snapshot;
    if (!_controller.isClosed) {
      _controller.add(snapshot);
    }
  }

  @override
  void dispose() {
    _controller.close();
  }
}
