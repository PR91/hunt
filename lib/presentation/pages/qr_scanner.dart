import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:hunt/util/constants.dart';
import 'package:hunt/util/local_storage.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QRScanner extends HookConsumerWidget {
  const QRScanner({
    Key? key,
    required this.nextRoute,
    required this.correctCode,
  }) : super(key: key);

  final String nextRoute;
  final String correctCode;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.dark));
    }, []);

    final globalState = ref.watch(globalStateProvider);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            color: Colors.black,
            child: MobileScanner(
                allowDuplicates: false,
                onDetect: (barcode, args) {
                  if (barcode.rawValue == null) {
                  } else {
                    final String code = barcode.rawValue!;
                    if (code == correctCode) {
                      SharedPreferencesRepository.putString(
                          CURRENT_ROUTE, nextRoute);
                      navigatorKey.currentState
                          ?.pushNamedAndRemoveUntil(nextRoute, (r) => false);
                    }
                    ref.read(globalStateProvider.notifier).setScanResult(code);
                  }
                }),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 50,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
