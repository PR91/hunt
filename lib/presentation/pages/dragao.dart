import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:hunt/util/constants.dart';
import 'package:hunt/util/local_storage.dart';
import 'package:latlong2/latlong.dart';
import 'package:vibration/vibration.dart';

class Dragao extends HookConsumerWidget {
  double myBearing(double a1, a2, b1, b2) {
    double dL = b2 - a2;

    double x = cos(b1) * sin(dL);
    double y = cos(a1) * sin(b1) - sin(a1) * cos(b1) * cos(dL);
    return atan2(x, y) * 57.2957795130823209;
  }

  double anotherOne(double p1, a1, p2, a2) {
    double y = sin(a2 - a1) * cos(p2);
    double x = cos(p1) * sin(p2) - sin(p1) * cos(p2) * cos(a2 - a1);
    double phi = radianToDeg(atan2(y, x));

    return (360 - ((phi + 360) % 360));
  }

  double bearing(double a1, double a2, double b1, double b2) {
    const double TWOPI = 6.2831853071795865;
    const double RAD2DEG = 57.2957795130823209;
    // if (a1 = b1 and a2 = b2) throw an error
    //double theta = atan2(b1 - a1, a2 - b2);
    double theta = atan2(b1 - a1, a2 - b2);
    if (theta < 0.0) theta += TWOPI;
    return RAD2DEG * theta;
  }

  const Dragao({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      ref.read(globalStateProvider.notifier).startLocationTracking();

      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light));
    }, []);

    final globalState = ref.watch(globalStateProvider);
    const Distance distance = Distance();
    final double m = distance.as(
        LengthUnit.Meter,
        LatLng(globalState.currentLocation?.latitude ?? 0,
            globalState.currentLocation?.longitude ?? 0),
        LatLng(41.1629709, -8.5853853));

    var b = anotherOne(globalState.currentLocation?.latitude ?? 0,
        globalState.currentLocation?.longitude ?? 0, 41.1629709, -8.5853853);
    var _text = "";

    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: m > 10
              ? StreamBuilder<CompassEvent>(
                  stream: FlutterCompass.events,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Text('Error reading heading: ${snapshot.error}');
                    }

                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    double? direction = snapshot.data!.heading;

                    if (direction! < 0) {
                      direction = 360 + direction;
                    }

                    var rotation = b - direction;

                    if (rotation < 0) {
                      rotation = 360 + rotation;
                    }

                    if (rotation < 1) {
                      Vibration.vibrate(amplitude: 50, duration: 100);
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 50,
                        ),
                        Text(
                          "Segue a Seta",
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 30),
                        ),
                        Text(
                          "Faz ai uns oitos para calibrar.",
                          style: const TextStyle(
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w400,
                              fontSize: 18),
                        ),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            child: Transform.rotate(
                              angle: degToRadian(rotation),
                              child: RotatedBox(
                                quarterTurns: 1,
                                child: Icon(
                                  Icons.chevron_left,
                                  size: 300,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          m.toStringAsFixed(0) + " m",
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 30),
                        ),
                        Text(
                          "Precisão:  " +
                              (globalState.currentLocation?.accuracy
                                      ?.toStringAsFixed(0) ??
                                  "100") +
                              " m",
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14),
                        ),
                        SizedBox(
                          height: 50,
                        )
                        // Text(
                        //   rotation.toStringAsFixed(2),
                        //   style:
                        //       const TextStyle(fontWeight: FontWeight.w700, fontSize: 40),
                        // ),
                      ],
                    );
                  },
                )
              : Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Image(image: AssetImage('assets/dragao.jpg')),
                      SizedBox(
                        height: 12,
                      ),
                      Text(
                        "Ano que nasceu este clube",
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 25),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Não vale ir a net, mas a resposta està ha vista",
                        style: TextStyle(
                            fontWeight: FontWeight.w400, fontSize: 20),
                        textAlign: TextAlign.justify,
                      ),
                      SizedBox(
                        height: 25,
                      ),
                      TextField(
                        onChanged: (value) => ref
                            .read(globalStateProvider.notifier)
                            .setInputText(value),
                        decoration: InputDecoration(
                          labelText: "Resposta",
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 3),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 3),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly
                        ], // Only numbers can be entered
                      ),
                      SizedBox(
                        height: 125,
                      ),
                      GestureDetector(
                        onTap: () {
                          if (globalState.inputText == "1893") {
                            SharedPreferencesRepository.putString(
                                CURRENT_ROUTE, "/final_challenge");
                            navigatorKey.currentState
                                ?.pushNamed("/final_challenge");
                          }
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
                                Icons.check,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        ));
  }
}
