import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:lahjah_app/shared/provider/main_nav_provider.dart';
import 'package:provider/provider.dart';
import 'app/lahjah_app.dart';
import 'features/booking/provider/booking_provider.dart';
import 'features/saved/provider/favourite_prover.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MainNavProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
      ],
      child: const LahjahApp(),
    ),
  );
}
