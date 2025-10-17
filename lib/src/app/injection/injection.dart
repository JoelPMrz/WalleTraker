import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';

final sl = GetIt.instance;

@InjectableInit(
  initializerName: r'$initSL',
  preferRelativeImports: true,
  asExtension: false,
)
Future<void> configureDependencies({
  String? environment,
  EnvironmentFilter? environmentFilter,
}) async {
  await $initSL(
    sl,
    environment: environment ?? Environment.dev,
    environmentFilter: environmentFilter,
  );
}