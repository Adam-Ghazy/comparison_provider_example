import 'package:flutter/material.dart';
import 'package:meet_dentist_app/modules/detail_dentist/views/detail_dentist_page.dart';
import 'package:meet_dentist_app/modules/index/views/index_page.dart';
import 'package:meet_dentist_app/modules/login/views/login_page.dart';
import 'package:meet_dentist_app/modules/splash/views/splash_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    SplashPage.routeName: (context) => const SplashPage(),
    LoginPage.routeName: (context) => const LoginPage(),
    IndexPage.routeName: (context) => const IndexPage(),
    DetailDentistPage.routeName: (context) {
      final args = ModalRoute.of(context)!.settings.arguments as String;
      return DetailDentistPage(id: args);
    },
  };
}
