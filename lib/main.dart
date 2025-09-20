import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hunt/hunt_app.dart';
import 'package:hunt/util/local_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesRepository.init();
  runApp(const ProviderScope(child: HuntApp()));
}
