import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:hunt/util/constants.dart';
import 'package:hunt/util/local_storage.dart';
import 'package:permission_handler/permission_handler.dart';

class Splash extends HookConsumerWidget {
  const Splash({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light));
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    Future.delayed(const Duration(seconds: 3), () async {
      var loc = await Permission.locationWhenInUse.status;
      var cam = await Permission.camera.status;

      ref
          .read(globalStateProvider.notifier)
          .setPermissions(location: loc.isGranted, camera: cam.isGranted);

      if (cam.isGranted && loc.isGranted) {
        // var nextRoute = SharedPreferencesRepository.getString(CURRENT_ROUTE);
        var nextRoute = "winner";
        navigatorKey.currentState?.pushNamedAndRemoveUntil(
            nextRoute == "" ? "/winner" : nextRoute, (r) => false);
      } else {
        navigatorKey.currentState
            ?.pushNamedAndRemoveUntil("/winner", (r) => false);
      }
    });

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        alignment: Alignment.center,
        color: Colors.black,
        child: Container(
          width: 165,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                "hunt",
                style: TextStyle(
                    fontSize: 65,
                    color: Colors.white,
                    fontWeight: FontWeight.w900),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Text(
                    "by ",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  Image(
                      height: 12,
                      image: AssetImage('assets/infinite_logo.png')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
