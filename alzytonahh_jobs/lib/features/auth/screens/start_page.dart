import 'package:alzytonahh_jobs/start_page/login_screen.dart';
import 'package:alzytonahh_jobs/user_dashbored/home-layout.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class StartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // User is logged in
      return HomeLayout();
    } else {
      // User is not logged in
      return LoginScreen();
    }
  }
}
