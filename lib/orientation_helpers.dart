import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';

// Orientation options
// Extend it and handle more options, if you need them
enum ScreenOrientation {
  portraitOnly,
  landscapeOnly,
  rotating,
}

// This function helps to build RouteSettings object for the orientation
RouteSettings rotationSettings(RouteSettings settings, ScreenOrientation rotation) {
  return RouteSettings(name: settings.name, arguments: rotation);
}

// NavigatorObserver which tracks the orientation
class NavigatorObserverWithOrientation extends NavigatorObserver {


  @override
  void didPop (Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute?.settings.arguments is ScreenOrientation) {
      _setOrientation(ScreenOrientation.landscapeOnly,settings: ScreenOrientation.rotating );
    } else {
      // Portrait-only is the default option
      _setOrientation(ScreenOrientation.portraitOnly, settings: ScreenOrientation.portraitOnly);
    }
  }

  @override
  void didPush(Route? route, Route? previousRoute) {
    if (route?.settings.arguments is ScreenOrientation) {
      _setOrientation(ScreenOrientation.landscapeOnly,settings: ScreenOrientation.rotating );
    } else {
      _setOrientation(ScreenOrientation.portraitOnly, settings: ScreenOrientation.portraitOnly);
    }
  }
}

// Set orientation
void _setOrientation(ScreenOrientation orientation, {required settings}) {
  List<DeviceOrientation> orientations;
  switch (orientation) {
    case ScreenOrientation.portraitOnly:
      orientations = [
        DeviceOrientation.portraitUp,
      ];
      break;
    case ScreenOrientation.landscapeOnly:
      orientations = [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ];
      break;
    case ScreenOrientation.rotating:
      orientations = [
        DeviceOrientation.portraitUp,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ];
      break;
  }
  SystemChrome.setPreferredOrientations(orientations);
}
