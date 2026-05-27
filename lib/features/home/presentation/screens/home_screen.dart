import 'package:flutter/material.dart';
import 'package:lahjah_app/features/home/presentation/widgets/search_screen.dart';

import '../widgets/home_top_screen.dart';
import '../widgets/language_center_card.dart';
import '../widgets/recommended_section.dart';
import '../widgets/section_header.dart';

// Data model for searchable items
class _Item {
  final String title;
  final String rating;
  final String image;
  final String category; // 'center' or 'culture'

  const _Item({
    required this.title,
    required this.rating,
    required this.image,
    required this.category,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String name = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = "";

  /// ALL ITEMS — add/remove entries here to manage your lists
  final List<_Item> _allItems = const [
    _Item(
      title: "Arabic Center Riyadh",
      rating: "4.7",
      image: "assets/images/img3.jpg",
      category: "center",
    ),
    _Item(
      title: "Jeddah Arabic Institute",
      rating: "4.6",
      image: "assets/images/img6.jpg",
      category: "center",
    ),
    _Item(
      title: "Arabic Center Dammam",
      rating: "4.7",
      image: "assets/images/img5.jpg",
      category: "center",
    ),
    _Item(
      title: "Desert Cultural Tour",
      rating: "4.7",
      image: "assets/images/img7.jpg",
      category: "culture",
    ),
    _Item(
      title: "Jeddah Cultural Experience",
      rating: "4.6",
      image: "assets/images/img8.jpg",
      category: "culture",
    ),
    _Item(
      title: "Riyadh Heritage Walk",
      rating: "4.7",
      image: "assets/images/img9.jpg",
      category: "culture",
    ),
  ];

  List<_Item> get _filtered {
    if (_searchQuery.trim().isEmpty) return _allItems;
    final q = _searchQuery.toLowerCase();
    return _allItems
        .where((item) => item.title.toLowerCase().contains(q))
        .toList();
  }

  List<_Item> _byCategory(String category) =>
      _filtered.where((i) => i.category == category).toList();

  @override
  Widget build(BuildContext context) {
    final centerItems = _byCategory("center");
    final cultureItems = _byCategory("culture");
    final isSearching = _searchQuery.trim().isNotEmpty;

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

              /// SEARCH BAR — filters cards as user types
              Search(
                onChanged: (value) {
                  setState(() => _searchQuery = value);
                },
              ),

              const SizedBox(height: 28),

              /// RECOMMENDED — hide while searching
              if (!isSearching) ...[
                SectionHeader(title: 'Recommended for you', onTapSeeAll: () {}),
                const SizedBox(height: 16),
                const RecommendedScreen(),
                const SizedBox(height: 28),
              ],

              /// POPULAR LANGUAGE CENTERS
              if (centerItems.isNotEmpty) ...[
                SectionHeader(
                  title: 'Popular Language Centers',
                  onTapSeeAll: () {},
                ),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (int i = 0; i < centerItems.length; i++) ...[
                        if (i > 0) const SizedBox(width: 14),
                        LanguageCenterCard(
                          title: centerItems[i].title,
                          rating: centerItems[i].rating,
                          image: centerItems[i].image,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],

              /// CULTURAL EXPERIENCE
              if (cultureItems.isNotEmpty) ...[
                SectionHeader(title: 'Cultural Experience', onTapSeeAll: () {}),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (int i = 0; i < cultureItems.length; i++) ...[
                        if (i > 0) const SizedBox(width: 14),
                        LanguageCenterCard(
                          title: cultureItems[i].title,
                          rating: cultureItems[i].rating,
                          image: cultureItems[i].image,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],

              /// NO RESULTS
              if (isSearching && centerItems.isEmpty && cultureItems.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 60),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 48,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No results for "$_searchQuery"',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
