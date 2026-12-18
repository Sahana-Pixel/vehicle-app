/// Represents the Bluetooth link state to the vehicle hardware.
enum ConnectionStatus {
  connected('Connected'),
  disconnected('Disconnected');

  const ConnectionStatus(this.label);

  final String label;

  bool get isConnected => this == ConnectionStatus.connected;
}

/// High-level operating state of the vehicle.
enum VehicleStatus {
  ready('Ready'),
  parked('Parked'),
  driving('Driving');

  const VehicleStatus(this.label);

  final String label;
}

/// Static vehicle profile metadata.
class VehicleInfo {
  const VehicleInfo({
    required this.model,
    required this.fuelType,
    required this.status,
  });

  final String model;
  final String fuelType;
  final VehicleStatus status;

  VehicleInfo copyWith({
    String? model,
    String? fuelType,
    VehicleStatus? status,
  }) {
    return VehicleInfo(
      model: model ?? this.model,
      fuelType: fuelType ?? this.fuelType,
      status: status ?? this.status,
    );
  }
}

/// Live sensor readings for the vehicle dashboard.
class VehicleTelemetry {
  const VehicleTelemetry({
    required this.fuelLevelPercent,
    required this.batteryVoltage,
    required this.speedKmh,
    required this.engineTempCelsius,
    required this.isSimulated,
  });

  final double fuelLevelPercent;
  final double batteryVoltage;
  final double speedKmh;
  final double engineTempCelsius;
  final bool isSimulated;

  VehicleTelemetry copyWith({
    double? fuelLevelPercent,
    double? batteryVoltage,
    double? speedKmh,
    double? engineTempCelsius,
    bool? isSimulated,
  }) {
    return VehicleTelemetry(
      fuelLevelPercent: fuelLevelPercent ?? this.fuelLevelPercent,
      batteryVoltage: batteryVoltage ?? this.batteryVoltage,
      speedKmh: speedKmh ?? this.speedKmh,
      engineTempCelsius: engineTempCelsius ?? this.engineTempCelsius,
      isSimulated: isSimulated ?? this.isSimulated,
    );
  }
}

/// Combined state emitted by a [VehicleDataService].
class VehicleSnapshot {
  const VehicleSnapshot({
    required this.connectionStatus,
    required this.vehicleInfo,
    required this.telemetry,
  });

  final ConnectionStatus connectionStatus;
  final VehicleInfo vehicleInfo;
  final VehicleTelemetry telemetry;

  VehicleSnapshot copyWith({
    ConnectionStatus? connectionStatus,
    VehicleInfo? vehicleInfo,
    VehicleTelemetry? telemetry,
  }) {
    return VehicleSnapshot(
      connectionStatus: connectionStatus ?? this.connectionStatus,
      vehicleInfo: vehicleInfo ?? this.vehicleInfo,
      telemetry: telemetry ?? this.telemetry,
    );
  }
}
