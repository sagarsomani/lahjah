import 'package:flutter/material.dart';
import 'package:lahjah_app/shared/provider/main_nav_provider.dart';
import 'package:provider/provider.dart';
import 'app/lahjah_app.dart';
import 'features/booking/provider/booking_provider.dart';
import 'features/saved/provider/favourite_prover.dart';

void main() {

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => MainNavProvider()),
      ChangeNotifierProvider(create: (_) => FavoriteProvider(),),
      ChangeNotifierProvider(create: (_) => BookingProvider(),),
    ],
    child: const LahjahApp(),
  ),);
}
