import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class Sensors extends HookConsumerWidget {
  const Sensors({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.light));
    }, []);

    final globalState = ref.watch(globalStateProvider);

    return Scaffold(
        body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: 200,
          width: 200,
          child: Text(
              'x: ${globalState.magData?.x}\ny: ${globalState.magData?.y}\nz: ${globalState.magData?.z}'),
        )
      ],
    ));
  }
}
