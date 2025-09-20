import 'package:flutter/material.dart';
import 'package:hunt/presentation/pages/bookshelf.dart';
import 'package:hunt/presentation/pages/compass.dart';
import 'package:hunt/presentation/pages/davey.dart';
import 'package:hunt/presentation/pages/final_challenge.dart';
import 'package:hunt/presentation/pages/ontro.dart';
import 'package:hunt/presentation/pages/lays.dart';
import 'package:hunt/presentation/pages/dragao.dart';
import 'package:hunt/presentation/pages/magnets.dart';
import 'package:hunt/presentation/pages/main.dart';
import 'package:hunt/presentation/pages/intro.dart';
import 'package:hunt/presentation/pages/permission.dart';
import 'package:hunt/presentation/pages/qr_scanner.dart';
import 'package:hunt/presentation/pages/sensors.dart';
import 'package:hunt/presentation/pages/splash.dart';
import 'package:hunt/presentation/pages/winner.dart';
import 'package:hunt/util/constants.dart';

class HuntApp extends StatelessWidget {
  const HuntApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hunt by Infinite',
      debugShowCheckedModeBanner: true,
      theme: ThemeData(
          primarySwatch: primaryBlack,
          visualDensity: VisualDensity.adaptivePlatformDensity),
      initialRoute: '/splash_login',
      navigatorKey: navigatorKey,
      onGenerateRoute: (settings) {
        if (settings.name == "/intro") {
          return PageRouteBuilder(
              settings:
                  settings, // Pass this to make popUntil(), pushNamedAndRemoveUntil(), works
              pageBuilder: (_, __, ___) => const Intro(),
              transitionsBuilder: (_, a, __, c) =>
                  FadeTransition(opacity: a, child: c));
        }

        if (settings.name == "/permission") {
          return PageRouteBuilder(
              settings:
                  settings, // Pass this to make popUntil(), pushNamedAndRemoveUntil(), works
              pageBuilder: (_, __, ___) => const Permission(),
              transitionsBuilder: (_, a, __, c) =>
                  FadeTransition(opacity: a, child: c));
        }
        if (settings.name == "/ontro") {
          return PageRouteBuilder(
              settings:
                  settings, // Pass this to make popUntil(), pushNamedAndRemoveUntil(), works
              pageBuilder: (_, __, ___) => const Ontro(),
              transitionsBuilder: (_, a, __, c) =>
                  FadeTransition(opacity: a, child: c));
        }
        if (settings.name == "/splash_login") {
          return MaterialPageRoute(builder: (_) => const Splash());
        }
        if (settings.name == "/qr_code") {
          final args = settings.arguments as QrArguments;
          return MaterialPageRoute(
              builder: (_) => QRScanner(
                    nextRoute: args.nextRoute,
                    correctCode: args.correctCode,
                  ));
        }
        if (settings.name == "/sensors") {
          return MaterialPageRoute(builder: (_) => const Sensors());
        }
        if (settings.name == "/winner") {
          return MaterialPageRoute(builder: (_) => const Winner());
        }
        if (settings.name == "/final_challenge") {
          return MaterialPageRoute(builder: (_) => const FinalChallenge());
        }
        if (settings.name == "/shelf") {
          return MaterialPageRoute(builder: (_) => const BookShelf());
        }
        if (settings.name == "/magnets") {
          return MaterialPageRoute(builder: (_) => const Magnets());
        }
        if (settings.name == "/davey") {
          return MaterialPageRoute(builder: (_) => const Davey());
        }
        if (settings.name == "/dragao") {
          return MaterialPageRoute(builder: (_) => const Dragao());
        }
        if (settings.name == "/compass") {
          return MaterialPageRoute(builder: (_) => const Compass());
        }
        if (settings.name == "/lays") {
          return MaterialPageRoute(builder: (_) => const Lays());
        }

        // return MaterialPageRoute(builder: (_) => MainScreen());
      },
    );
  }
}

class QrArguments {
  String nextRoute;
  String correctCode;
  QrArguments({
    required this.nextRoute,
    required this.correctCode,
  });
}
