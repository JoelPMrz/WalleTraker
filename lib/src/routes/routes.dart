import 'package:beamer/beamer.dart';

extension URIParser on RouteInformationSerializable {
  Uri get uri => routeInformation.uri;
}

abstract class Routes {
  Routes._();

  /// Home route `/home`
  static String get home => '/home';

  /// Auth route `/login`
  static String get auth => '/login';

// Agrega más rutas estáticas aquí a medida que creas más features
}