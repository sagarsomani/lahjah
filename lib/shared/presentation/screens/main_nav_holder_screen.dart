import 'package:flutter/material.dart';
import 'package:lahjah_app/features/Home/presentation/screens/home_screen.dart';
import 'package:lahjah_app/features/booking/presentation/screens/booking_screen.dart';
import 'package:lahjah_app/features/explore/presentation/screens/explore_screen.dart';
import 'package:lahjah_app/features/package/presentation/screens/package_details_screens.dart';
import 'package:lahjah_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:provider/provider.dart';
import '../../../../app/app_colors.dart';

import '../../../features/booking/presentation/screens/my_booking_screen.dart';
import '../../../features/saved/presentation/screens/saved_screen.dart';
import '../../provider/main_nav_provider.dart';



class MainNavHolderScreen extends StatefulWidget {
  const MainNavHolderScreen({super.key});

  static const String name = '/main-nav-holder';

  @override
  State<MainNavHolderScreen> createState() => _MainNavHolderScreenState();
}

class _MainNavHolderScreenState extends State<MainNavHolderScreen> {
  final List<Widget> _screens = [
    HomeScreen(),
    ExploreScreen(),
    MyBookingsScreen(),
    SavedScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<MainNavProvider>(
        builder: (context, mainNavProvider, _) {
          return Scaffold(
            body: _screens[mainNavProvider.selectedIndex],
            bottomNavigationBar: BottomNavigationBar(
              selectedItemColor: AppColors.themeColor,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: true,
              onTap: mainNavProvider.setIndex,
              currentIndex: mainNavProvider.selectedIndex,
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home),
                    label:"home"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search),
                  label:"Explore",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart),
                  label: "Bookings",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_outline),
                  label:"Saved",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.people),
                  label:"Profile",
                ),
              ],
            ),
          );
        }
    );
  }
}
