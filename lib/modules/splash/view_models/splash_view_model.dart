import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meet_dentist_app/modules/index/views/index_page.dart';
import 'package:meet_dentist_app/modules/login/views/login_page.dart';

class SplashViewModel extends ChangeNotifier {
  void init(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        // Jika user sudah login, arahkan ke IndexPage (Dashboard)
        Navigator.pushReplacementNamed(context, IndexPage.routeName);
      } else {
        // Jika belum login, arahkan ke LoginPage
        Navigator.pushReplacementNamed(context, LoginPage.routeName);
      }
    });
  }
}
