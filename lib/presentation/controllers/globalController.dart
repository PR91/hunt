import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalState.dart';
import 'package:location/location.dart' as loc;
import 'package:permission_handler/permission_handler.dart';
import 'package:sensors_plus/sensors_plus.dart';

final globalStateProvider =
    StateNotifierProvider.autoDispose<GlobalStateProvider, GlobalState>(
  (ref) => GlobalStateProvider(),
);

class GlobalStateProvider extends StateNotifier<GlobalState> {
  GlobalStateProvider() : super(GlobalState.initial());
  late loc.Location _location;

  void setInputText(String text) {
    state = state.copyWith(inputText: text);
  }

  void startSensorTracking() async {
    accelerometerEvents.listen((AccelerometerEvent event) {
      state = state.copyWith(accelData: event);
    });

    magnetometerEvents.listen((MagnetometerEvent event) {
      state = state.copyWith(magData: event);
    });
  }

  void setSratchState(bool status) {
    state = state.copyWith(scratchFinished: status);
  }

  void startLocationTracking() async {
    var status = await Permission.locationWhenInUse.status;

    if (status.isGranted) {
      _location = loc.Location();
      _location.onLocationChanged.listen((l) {
        state = state.copyWith(currentLocation: l);
      });
      loc.LocationData ldata = await _location.getLocation();
    }
  }

  setScanResult(String result) {
    state = state.copyWith(scanResult: result);
  }

  setPermissions({bool? location, bool? camera}) {
    state =
        state.copyWith(locationPermission: location, cameraPermission: camera);
  }

  checkForLocationPermission() async {
    var loc = await Permission.locationWhenInUse.status;
    var cam = await Permission.locationWhenInUse.status;

    if (loc.isDenied || cam.isDenied) {
      Map<Permission, PermissionStatus> statuses = await [
        Permission.location,
        Permission.camera,
      ].request();

      loc = await Permission.locationWhenInUse.status;
      cam = await Permission.locationWhenInUse.status;

      setPermissions(location: loc.isGranted, camera: cam.isGranted);

      if (await Permission.location.isGranted) {
        startLocationTracking();
      }

      // state = state.copyWith(locationPermission: status.isGranted);
    }
  }
}
