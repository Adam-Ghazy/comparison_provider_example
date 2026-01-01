import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meet_dentist_app/modules/login/views/login_page.dart';

class ProfileViewModel extends ChangeNotifier {
  User? user = FirebaseAuth.instance.currentUser;

  Future<void> logout(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();
      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          LoginPage.routeName,
          (route) => false,
        );
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
