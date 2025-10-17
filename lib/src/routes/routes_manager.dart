import 'dart:developer';

import 'package:beamer/beamer.dart';
import 'package:flutter/widgets.dart';
import 'package:walletracker/src/routes/routes.dart';
import '../features/home/routes/location.dart';
import '../features/auth/routes/location.dart';

/// A Wrapper class that wraps [BeamLocation] and
/// helps in creating [RouterDelegate]
abstract class RouteManager {
  /// All the registered locations in the app.
  static final locations = <BeamLocation>[
    HomeLocation(),
    AuthLocation(),
  ];

  /// [RouterDelegate] for this manager
  static BeamerDelegate delegate = BeamerDelegate(
    locationBuilder: BeamerLocationBuilder(beamLocations: locations),
    notFoundPage: const BeamPage(
      child: NotFoundPage(),
    ),
    navigatorObservers: [
      CustomNavigatorObserver(),
    ],
    routeListener: (info, _) {
      log("Next Route : ${info.uri.path}");
    },
  );
}

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("404 - Ruta no encontrada", style: TextStyle(fontSize: 24)));
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    log('PUSH: ${route.settings.name}');
  }

  @override
  void didRemove(Route route, Route? previousRoute) {
    super.didRemove(route, previousRoute);
    log("REMOVED: ${route.settings.name}");
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    log("POP: ${route.settings.name}");
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    log('REPLACED: '
        '${oldRoute?.settings.name}, '
        'with: ${newRoute?.settings.name}');
  }
}