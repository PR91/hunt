import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/presentation/controllers/globalController.dart';
import 'package:hunt/util/constants.dart';
import 'package:hunt/util/local_storage.dart';

class Intro extends HookConsumerWidget {
  const Intro({super.key});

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
                "Olá Sócia 👋",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 60),
                textAlign: TextAlign.right,
              ),
              SizedBox(
                height: 12,
              ),
              Text(
                "Antes de mais, feliz aniversário!",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
                textAlign: TextAlign.right,
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Isto é uma ideia antiga, corria o ano 2020 quando eu me lembrei da ideia para fazermos uma app destas, a permissa é simples, e não acho que havia melhor maneira de te introduzir à ideia do que experienciares em primeira mão. Preparada?",
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                textAlign: TextAlign.justify,
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Hunt Time",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
                textAlign: TextAlign.right,
              ),
              Text(
                "Office Ed.",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 10),
                textAlign: TextAlign.right,
              ),
              SizedBox(
                height: 25,
              ),
              GestureDetector(
                onTap: () {
                  SharedPreferencesRepository.putString(
                      CURRENT_ROUTE, "/shelf");
                  navigatorKey.currentState
                      ?.pushNamedAndRemoveUntil("/shelf", (r) => false);
                },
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
            ],
          ),
        )),
      ),
    );
  }
}
