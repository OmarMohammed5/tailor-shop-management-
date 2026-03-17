import 'package:flutter/material.dart';
import 'package:tafseel_app/core/data/models/customer_model.dart';
import 'package:tafseel_app/core/routing/routes.dart';
import 'package:tafseel_app/features/add_customer/ui/screens/add_customer_screen.dart';
import 'package:tafseel_app/features/auth/screens/login_screen.dart';
import 'package:tafseel_app/features/auth/screens/profile_screen.dart';
import 'package:tafseel_app/features/auth/screens/signup_screen.dart';
import 'package:tafseel_app/features/customer_details/ui/screens/customer_details_screen.dart';
import 'package:tafseel_app/features/home/ui/screen/home_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case Routes.loginScreen:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.signupScreen:
        return MaterialPageRoute(builder: (_) => SignupScreen());
      case Routes.profileScreen:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      case Routes.addCustomerScreen:
        final customer = settings.arguments as CustomerModel?;
        return MaterialPageRoute(
          builder: (_) => AddCustomerScreen(customer: customer),
        );
      case Routes.customerDetailsScreen:
        final customer = settings.arguments as CustomerModel;
        return MaterialPageRoute(
          builder: (_) => CustomerDetailsScreen(customer: customer),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text("No Route defined for ${settings.name}")),
          ),
        );
    }
  }
}
