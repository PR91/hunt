import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:hunt/util/constants.dart';
import 'package:hunt/util/local_storage.dart';

class Permission extends HookConsumerWidget {
  const Permission({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalState = ref.watch(globalStateProvider);

    useEffect(() {
      ref.read(globalStateProvider.notifier).checkForLocationPermission();

      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.light));
    }, []);

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        alignment: Alignment.bottomRight,
        color: Colors.white,
        child: SafeArea(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(
                      onTap: () =>
                          {navigatorKey.currentState?.pushNamed("/compass")},
                      child: Opacity(
                        opacity: globalState.cameraPermission ? 1 : 0.15,
                        child: Container(
                          height: 120,
                          width: 120,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(60),
                          ),
                          child: const Icon(
                            Icons.camera,
                            color: Colors.white,
                            size: 50,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () =>
                          {navigatorKey.currentState?.pushNamed("/sensors")},
                      child: Opacity(
                        opacity: globalState.locationPermission ? 1 : 0.15,
                        child: Container(
                          height: 120,
                          width: 120,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(60),
                          ),
                          child: const Icon(
                            Icons.location_on,
                            color: Colors.white,
                            size: 50,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Text(
                "a parte chata, permissões.",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 45),
                textAlign: TextAlign.right,
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "para a app funcionar corretamente, precisamos de saber a tua localização, e não, não a recolhemos, o processamento é feito localmente",
                style: TextStyle(
                    fontSize: 12, color: Color.fromARGB(255, 125, 125, 125)),
                textAlign: TextAlign.right,
              ),
              const SizedBox(
                height: 25,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      SharedPreferencesRepository.putString(
                          CURRENT_ROUTE, "/intro");
                      var nextRoute =
                          SharedPreferencesRepository.getString(CURRENT_ROUTE);
                      if (nextRoute == "") {
                        nextRoute == "/intro";
                        SharedPreferencesRepository.putString(
                            CURRENT_ROUTE, "/intro");
                      }
                      if (globalState.locationPermission &&
                          globalState.cameraPermission)
                        navigatorKey.currentState?.pushNamed(nextRoute);
                    },
                    child: Opacity(
                      opacity: globalState.locationPermission &&
                              globalState.cameraPermission
                          ? 1
                          : 0.15,
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Icon(
                          Icons.chevron_right,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        )),
      ),
    );
  }
}
