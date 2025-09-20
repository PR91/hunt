import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/hunt_app.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:hunt/util/constants.dart';
import 'package:hunt/util/local_storage.dart';
import 'package:scratcher/scratcher.dart';

class Winner extends HookConsumerWidget {
  const Winner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalState = ref.watch(globalStateProvider);
    late ConfettiController _controllerLeft;
    late ConfettiController _controllerRight;
    _controllerLeft = ConfettiController(duration: const Duration(seconds: 10));
    _controllerRight =
        ConfettiController(duration: const Duration(seconds: 10));

    useEffect(() {
      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark));
    }, []);

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        alignment: Alignment.bottomRight,
        color: Colors.white,
        child: SafeArea(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("🎁 🎁 🎁",
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 30)),
                  SizedBox(
                    height: 15,
                  ),
                  Scratcher(
                    brushSize: 50,
                    threshold: 90,
                    key: scratchKey,
                    color: Colors.white,
                    onThreshold: () {
                      _controllerLeft.play();
                      _controllerRight.play();
                      ref
                          .read(globalStateProvider.notifier)
                          .setSratchState(true);
                      scratchKey.currentState
                          ?.reveal(duration: Duration(milliseconds: 500));
                    },
                    child: Image(
                        image: AssetImage('assets/tears_of_the_kingdom.jpg')),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Opacity(
                    opacity: globalState.scratchFinished! ? 1 : 0,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                              image: AssetImage('assets/fnac.jpg'),
                              height: 40,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 5),
                              child: Text("Gaia Shopping | 12/05/2023",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 20)),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        GestureDetector(
                          onTap: () {
                            SharedPreferencesRepository.putString(
                                CURRENT_ROUTE, "/ontro");
                            navigatorKey.currentState?.pushNamed("/ontro");
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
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
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.topRight,
                child: ConfettiWidget(
                  confettiController: _controllerRight,
                  blastDirection: pi, // radial value - LEFT
                  particleDrag: 0.05, // apply drag to the confetti
                  emissionFrequency: 0.05, // how often it should emit
                  numberOfParticles: 20, // number of particles to emit
                  gravity: 0.05, // gravity - or fall speed
                  shouldLoop: false,
                  // manually specify the colors to be used
                ),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: ConfettiWidget(
                  confettiController: _controllerLeft,
                  blastDirection: 0, // radial value - LEFT
                  particleDrag: 0.05, // apply drag to the confetti
                  emissionFrequency: 0.05, // how often it should emit
                  numberOfParticles: 20, // number of particles to emit
                  gravity: 0.05, // gravity - or fall speed
                  shouldLoop: false,
                  // manually specify the colors to be used
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}
