import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/hunt_app.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:hunt/util/constants.dart';

class Lays extends HookConsumerWidget {
  const Lays({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalState = ref.watch(globalStateProvider);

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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Image(image: AssetImage('assets/lays.png')),
                SizedBox(
                  height: 12,
                ),
                Text(
                  "Whoopsy",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
                  textAlign: TextAlign.right,
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Arruina qualquer MyFitnessPal",
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                  textAlign: TextAlign.justify,
                ),
                SizedBox(
                  height: 125,
                ),
                GestureDetector(
                  onTap: () => {
                    navigatorKey.currentState?.pushNamed("/qr_code",
                        arguments: QrArguments(
                            nextRoute: "/dragao", correctCode: "8410199002402"))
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
                          Icons.view_week,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
