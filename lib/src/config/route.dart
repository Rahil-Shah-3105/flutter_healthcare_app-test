import 'package:flutter/material.dart';
import 'package:flutter_healthcare_app/src/pages/detail_page.dart';
import 'package:flutter_healthcare_app/src/pages/doctor_consultant_page.dart';
import 'package:flutter_healthcare_app/src/pages/splash_page.dart';
import 'package:flutter_healthcare_app/src/widgets/coustom_route.dart';

class Routes {
  static Map<String, WidgetBuilder> getRoute() {
	print("[DEBUG] >>> Entering getRoute()");
	print("[DEBUG] <<< Exiting getRoute()");
    return <String, WidgetBuilder>{
      '/': (_) => SplashPage(),
      '/HomePage': (_) => DoctorConsultantPage(),
    };
  }

  static Route onGenerateRoute(RouteSettings settings) {
	print("[DEBUG] >>> Entering onGenerateRoute(settings=${settings})");
    final List<String> pathElements = settings.name.split('/');
    if (pathElements[0] != '' || pathElements.length == 1) {
	print("[DEBUG] onGenerateRoute(settings=${settings}): pathElements → ${pathElements}");
      return null;
    }
    switch (pathElements[1]) {
      case "DetailPage":
		print("[DEBUG] <<< Exiting onGenerateRoute(settings=${settings})");
        return CustomRoute<bool>(
            builder: (BuildContext context) => DetailPage(
                  doctor: settings.arguments,
                ));
    }
  }
}
