import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:walletracker/src/routes/routes.dart';

class AuthLocation extends BeamLocation<BeamState> {
  @override
  List<Pattern> get pathPatterns => [Routes.auth];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    return [
      BeamPage(
        key: const ValueKey('auth'),
        title: 'Login',
        child: Scaffold(
          appBar: AppBar(title: const Text('Login')),
          body: const Center(child: Text('Pantalla de Autenticación de Prueba')),
        ),
      ),
    ];
  }
}