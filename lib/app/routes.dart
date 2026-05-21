import 'package:flutter/material.dart';
import 'package:lahjah_app/features/auth/presentation/screens/inistitution_register_screen.dart';
import 'package:lahjah_app/features/auth/presentation/screens/select_role_screen.dart';
import 'package:lahjah_app/features/auth/presentation/screens/onboarding_screen.dart';
import '../features/Home/presentation/screens/home_screen.dart';
import '../features/auth/presentation/screens/family_hosting_registration_screen.dart';
import '../features/auth/presentation/screens/sign_in_screen.dart';
import '../features/auth/presentation/screens/sign_up_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/auth/presentation/screens/tourist_register_screen.dart';
import '../features/explore/presentation/screens/explore_screen.dart';
import '../shared/presentation/screens/main_nav_holder_screen.dart';

class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    late Widget widget;
    switch (settings.name) {
      case SplashScreen.name:
        widget = SplashScreen();
      case MainNavHolderScreen.name:
        widget = MainNavHolderScreen();
      case SignInScreen.name:
        widget = SignInScreen();
      case OnboardingScreen.name:
        widget = OnboardingScreen();
      case SignUpScreen.name:
        widget = SignUpScreen();
      case HomeScreen.name:
        widget = HomeScreen();
      case ExploreScreen.name:
        widget = ExploreScreen();
      case SelectRoleScreen.name:
        widget = SelectRoleScreen();
      case InstituteRegistrationScreen.name:
        widget = InstituteRegistrationScreen();
      case FamilyHostingRegistrationScreen.name:
        widget = FamilyHostingRegistrationScreen();
      case TourGuideRegistrationScreen.name:
        widget = TourGuideRegistrationScreen();




    }
    return MaterialPageRoute(builder: (context) => widget);
  }
}