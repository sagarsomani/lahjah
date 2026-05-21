import 'package:flutter/material.dart';

import '../widgets/home_top_screen.dart';
import '../widgets/language_center_card.dart';
import '../widgets/recommended_section.dart';
import '../widgets/section_header.dart';
import '../widgets/serach_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String name = '/home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              /// TOP BAR
              const HomeTopScreen(),

              const SizedBox(height: 22),

              /// SEARCH BAR
              const Search(),

              const SizedBox(height: 28),

              /// RECOMMENDED TITLE
              SectionHeader(
                title: 'Recommended for you',
                onTapSeeAll: () {},
              ),

              const SizedBox(height: 16),

              /// BIG CARD
              const RecommendedScreen(),

              const SizedBox(height: 28),

              /// POPULAR TITLE
              SectionHeader(
                title: 'Popular Language Centers',
                onTapSeeAll: () {},
              ),

              const SizedBox(height: 16),

              /// HORIZONTAL CARDS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: const [
                    LanguageCenterCard(
                      title: "Arabic Center\nRiyadh",
                      rating: "4.7",
                      image: "assets/images/img3.jpg",
                    ),


                    SizedBox(width: 14),

                    LanguageCenterCard(
                      title: "Jeddah Arabic\nInstitute",
                      rating: "4.6",
                      image: "assets/images/img6.jpg",
                    ),

                    SizedBox(width: 14),

                    LanguageCenterCard(
                      title: "Arabic Center\nRiyadh",
                      rating: "4.7",
                      image: "assets/images/img5.jpg",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// CULTURE TITLE
              SectionHeader(
                title: 'Cultural Experience',
                onTapSeeAll: () {},
              ),

              const SizedBox(height: 16),

              /// HORIZONTAL CARDS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: const [
                    LanguageCenterCard(
                      title: "Arabic Center\nRiyadh",
                      rating: "4.7",
                      image: "assets/images/img7.jpg",
                    ),

                    SizedBox(width: 14),

                    LanguageCenterCard(
                      title: "Jeddah Arabic\nInstitute",
                      rating: "4.6",
                      image: "assets/images/img8.jpg",
                    ),

                    SizedBox(width: 14),

                    LanguageCenterCard(
                      title: "Arabic Center\nRiyadh",
                      rating: "4.7",
                      image: "assets/images/img9.jpg",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}