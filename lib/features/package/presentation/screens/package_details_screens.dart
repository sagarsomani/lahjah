import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lahjah_app/shared/presentation/screens/main_nav_holder_screen.dart';

import '../../../booking/presentation/screens/booking_screen.dart';
import '../../../saved/provider/favourite_prover.dart';


class PackageDetailsScreen extends StatelessWidget {
  const PackageDetailsScreen({
    super.key,
    required this.title,
    required this.image,
    required this.price,
  });

  static const String name = '/package-details';

  final String title;
  final String image;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [

          // SCROLL CONTENT
          ListView(
            padding: EdgeInsets.zero,
            children: [

              // HERO IMAGE
              Stack(
                children: [
                  Image.asset(
                    image,
                    height: 320,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  Container(
                    height: 320,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.2),
                          Colors.black.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),

                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          _iconButton(
                            Icons.arrow_back,
                                () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      MainNavHolderScreen(),
                                ),
                              );
                            },
                          ),

                          // FAVORITE BUTTON
                          Consumer<FavoriteProvider>(
                            builder: (
                                context,
                                favoriteProvider,
                                child,
                                ) {
                              final isSaved =
                              favoriteProvider
                                  .isSaved(title);

                              return _iconButton(
                                isSaved
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                    () {
                                  favoriteProvider
                                      .toggleFavorite(
                                    title: title,
                                    image: image,
                                    price: price,
                                  );
                                },
                                iconColor: isSaved
                                    ? Colors.red
                                    : Colors.white,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // DETAILS
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: Colors.black54,
                          size: 18,
                        ),
                        SizedBox(width: 4),
                        Text(
                          "Doha, Qatar",
                          style: TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "2 Weeks",
                          style: TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Text(
                      price,
                      style: const TextStyle(
                        color: Color(0xFFFF7A00),
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      "About Package",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Experience Arabic through real cultural immersion, daily speaking practice, traditional food, guided local activities, and authentic community interaction.",
                      style: TextStyle(
                        color: Colors.black54,
                        height: 1.6,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      "What's Included",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    _includedItem(
                        "Accommodation"),
                    _includedItem(
                        "Daily Arabic Sessions"),
                    _includedItem(
                        "Cultural Tours"),
                    _includedItem(
                        "Meals Included"),
                    _includedItem(
                        "Airport Pickup"),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ],
          ),

          // BOOK BUTTON
          Positioned(
            left: 16,
            right: 16,
            bottom: 20,
            child: SizedBox(
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(0xFFFF7A00),
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                        16),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingScreen(
                        title: title,
                        image: image,
                        price: price,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Book Now",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                    FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _includedItem(
      String text) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: Color(0xFFFF7A00),
            size: 20,
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _iconButton(
      IconData icon,
      VoidCallback onTap, {
        Color iconColor = Colors.white,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color:
          Colors.black.withOpacity(0.4),
          borderRadius:
          BorderRadius.circular(
              100),
        ),
        child: Icon(
          icon,
          color: iconColor,
        ),
      ),
    );
  }
}