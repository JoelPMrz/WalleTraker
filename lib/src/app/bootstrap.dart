// /lib/src/app/bootstrap.dart

import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:walletracker/src/app/injection/injection.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {

  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

  const environment = String.fromEnvironment('FLAVOR');
  await configureDependencies(environment: environment);

  runApp(await builder());
}