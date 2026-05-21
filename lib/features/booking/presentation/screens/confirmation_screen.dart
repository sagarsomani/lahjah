import 'package:flutter/material.dart';
import '../../../../shared/presentation/screens/main_nav_holder_screen.dart';


class ConfirmationScreen
    extends StatelessWidget {
  const ConfirmationScreen({
    super.key,
    required this.title,
    required this.image,
  });

  static const String name =
      '/confirmation-screen';

  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      Colors.white,
      body: Padding(
        padding:
        const EdgeInsets.all(
            20),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment
              .center,
          children: [
            const Icon(
              Icons.check_circle,
              size: 100,
              color:
              Colors.green,
            ),

            const SizedBox(
                height: 20),

            const Text(
              "Booking Confirmed!",
              style: TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight
                    .bold,
              ),
            ),

            const SizedBox(
                height: 30),

            ClipRRect(
              borderRadius:
              BorderRadius
                  .circular(
                  16),
              child: Image.asset(
                image,
                height: 120,
                fit:
                BoxFit.cover,
              ),
            ),

            const SizedBox(
                height: 12),

            Text(
              title,
              style:
              const TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(
                height: 40),

            SizedBox(
              width:
              double.infinity,
              height: 56,
              child:
              ElevatedButton(
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  const Color(
                      0xFFFF7A00),
                ),
                onPressed: () {
                  Navigator
                      .pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder:
                          (_) =>
                      const MainNavHolderScreen(),
                    ),
                        (route) =>
                    false,
                  );
                },
                child:
                const Text(
                  "Go Home",
                  style:
                  TextStyle(
                    color: Colors
                        .white,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}