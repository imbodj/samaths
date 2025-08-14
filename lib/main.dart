import 'package:flutter/material.dart';

import 'ListeChapitres.dart';
import 'monEcranDaccueil.dart';
import 'orientation_helpers.dart';
import 'routes.dart';


void main() {
 // WidgetsFlutterBinding.ensureInitialized();
  // Initialize without device test ids
 // Admob.initialize();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _observer = NavigatorObserverWithOrientation();


  @override
  Widget build(BuildContext context) {
    Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
      if (settings.name == AppRoutes.home) {
        return MaterialPageRoute(builder: (context) => MonEcranDaccueil());
      } else if (settings.name == AppRoutes.portrait) {
        return MaterialPageRoute(builder: (context) => ListeChapitres());
        //  }else if  (settings.name == AppRoutes.landscape) {
        // return MaterialPageRoute(
        // builder: (context) => Exercices(text, position),
        //   settings: rotationSettings(settings, ScreenOrientation.landscapeOnly),
        // )
      }
      return null;
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MonEcranDaccueil(),

      onGenerateRoute: _onGenerateRoute,
      navigatorObservers: [_observer],
    );
  }

  @override
  void initState() {
    super.initState();
  }
}
