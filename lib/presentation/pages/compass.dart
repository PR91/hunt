import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalController.dart';

class Compass extends HookConsumerWidget {
  const Compass({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light));
    }, []);

    final globalState = ref.watch(globalStateProvider);

    return Scaffold(
      body: SafeArea(
        child: StreamBuilder<CompassEvent>(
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

            return Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                direction.toStringAsFixed(2),
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 60),
              ),
            );
          },
        ),
      ),
    );
  }
}
