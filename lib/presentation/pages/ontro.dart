import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:hunt/util/constants.dart';
import 'package:hunt/util/local_storage.dart';

class Ontro extends HookConsumerWidget {
  const Ontro({super.key});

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
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "E chegamos ao fim.",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 60),
                textAlign: TextAlign.right,
              ),
              SizedBox(
                height: 12,
              ),
              Text(
                "Espero que te tenhas divertido uma fração que eu me diverti a montar isto para ti! E agora só preciso do teu feedback se achas que isto é uma ideia viável",
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                textAlign: TextAlign.justify,
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Feliz Aniversário Raquel 😊",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
                textAlign: TextAlign.right,
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        )),
      ),
    );
  }
}
