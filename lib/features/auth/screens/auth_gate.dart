import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/features/auth/screens/login_screen.dart';
import 'package:tafseel_app/features/home/ui/screen/home_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // if Still Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: Center(
              child: CupertinoActivityIndicator(
                color: ColorsManager.mainGreenColor,
              ),
            ),
          );
        }

        // if User Log in
        if (snapshot.hasData) {
          return HomeScreen();
        }

        // if User not Log in
        return LoginScreen();
      },
    );
  }
}
