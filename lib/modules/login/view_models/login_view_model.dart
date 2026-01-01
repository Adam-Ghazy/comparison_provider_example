import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:meet_dentist_app/helpers/dialog_helper.dart';
import 'package:meet_dentist_app/modules/index/views/index_page.dart';
import 'package:meet_dentist_app/modules/login/repositorys/login_repository.dart';
import 'package:meet_dentist_app/modules/profile/models/user_me_model.dart';
import 'package:meet_dentist_app/services/service_preferences.dart';

class LoginViewModel extends ChangeNotifier {
  LoginRepository repository = LoginRepository();

  Future<void> onSignIn(BuildContext context) async {
    final GoogleSignIn signIn = GoogleSignIn.instance;
    await signIn.initialize(
      serverClientId:
          "8390422234-nacm7ac50r122ns00q26btdf9baroo8h.apps.googleusercontent.com",
    );
    final GoogleSignInAccount? googleUser = await signIn.authenticate();

    if (googleUser != null) {
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.idToken,
        idToken: googleAuth.idToken,
      );

      // Dialog loading sebelum proses sign-in ke Firebase
      DialogHelper.showLoading(context);

      try {
        User? user = (await FirebaseAuth.instance.signInWithCredential(
          credential,
        )).user;

        if (user != null) {
          // Cek apakah user sudah terdaftar di backend
          UserMeModel? resp = await repository.checkUserExits(user.uid);

          if (resp != null) {
            // Jika sudah terdaftar
            await PreferenceService.setProfileMe(resp.toJson());
            if (context.mounted) {
              DialogHelper.hideLoading(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                IndexPage.routeName,
                (route) => false,
              );
            }
          } else {
            // Jika belum terdaftar
            UserMeModel? resp = await repository.registerUser({
              "name": user.displayName,
              "email": user.email,
              "photo": user.photoURL,
              "firebase_id": user.uid,
            });

            if (resp != null) {
              await PreferenceService.setProfileMe(resp.toJson());
              if (context.mounted) {
                DialogHelper.hideLoading(context);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  IndexPage.routeName,
                  (route) => false,
                );
              }
            } else {
              if (context.mounted) DialogHelper.hideLoading(context);
            }
          }
        } else {
          if (context.mounted) DialogHelper.hideLoading(context);
        }
      } catch (e) {
        if (context.mounted) DialogHelper.hideLoading(context);
        // Pesan error jika login gagal
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Login Failed: $e")));
      }
    }
  }
}
