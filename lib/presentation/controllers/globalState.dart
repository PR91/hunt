import 'package:location/location.dart';
import 'package:sensors_plus/sensors_plus.dart';

class GlobalState {
  final bool locationPermission;
  final bool cameraPermission;
  final String scanResult;
  final Location? location;
  final String? inputText;
  final LocationData? currentLocation;
  final AccelerometerEvent? accelData;
  final MagnetometerEvent? magData;
  final bool? scratchFinished;
  GlobalState(
      {required this.locationPermission,
      required this.cameraPermission,
      required this.scanResult,
      required this.location,
      required this.inputText,
      required this.currentLocation,
      required this.accelData,
      required this.magData,
      required this.scratchFinished});

  factory GlobalState.initial() {
    return GlobalState(
        locationPermission: false,
        cameraPermission: false,
        scanResult: "",
        location: null,
        inputText: "",
        currentLocation: null,
        accelData: null,
        magData: null,
        scratchFinished: false);
  }

  GlobalState copyWith({
    bool? locationPermission,
    bool? cameraPermission,
    String? scanResult,
    Location? location,
    String? inputText,
    LocationData? currentLocation,
    AccelerometerEvent? accelData,
    MagnetometerEvent? magData,
    bool? scratchFinished,
  }) {
    return GlobalState(
        locationPermission: locationPermission ?? this.locationPermission,
        cameraPermission: cameraPermission ?? this.cameraPermission,
        scanResult: scanResult ?? this.scanResult,
        location: location ?? this.location,
        inputText: inputText ?? this.inputText,
        currentLocation: currentLocation ?? this.currentLocation,
        accelData: accelData ?? this.accelData,
        magData: magData ?? this.magData,
        scratchFinished: scratchFinished ?? this.scratchFinished);
  }
}
