import 'package:beamer/beamer.dart';
import 'package:flutter/widgets.dart';
import 'package:walletracker/src/features/home/presentation/home_screen.dart';
import 'package:walletracker/src/routes/routes.dart';

class HomeLocation extends BeamLocation<BeamState> {
  @override
  List<Pattern> get pathPatterns => ['/', Routes.home];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    return [
      const BeamPage(
        key: ValueKey('home'),
        title: 'Home',
        child: HomeScreen(),
      ),
    ];
  }
}