import 'package:flutter/material.dart';
import 'package:lahjah_app/features/home/presentation/widgets/search_screen.dart';

import '../../../../app/app_colors.dart';
import '../../../package/presentation/screens/package_details_screens.dart';

// Data model for a course/listing
class _CourseItem {
  final String title;
  final String city;
  final String duration;
  final String price;
  final String rating;
  final String image;
  final String type; // "Courses", "Stays", "Experiences"

  const _CourseItem({
    required this.title,
    required this.city,
    required this.duration,
    required this.price,
    required this.rating,
    required this.image,
    required this.type,
  });
}

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  static const String name = '/explore';

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  /// SELECTED TAB
  int selectedTab = 0;

  /// SEARCH QUERY
  String _searchQuery = "";

  /// DROPDOWN VALUES
  String selectedPrice = "Price";
  String selectedDuration = "Duration";
  String selectedType = "Type";
  String selectedCity = "City";

  final List<String> tabs = ["All", "Courses", "Stays", "Experiences"];

  /// ALL ITEMS — edit this list to add/remove cards
  final List<_CourseItem> _allItems = const [
    _CourseItem(
      title: "Intensive Arabic Program",
      city: "Riyadh",
      duration: "2–8 weeks",
      price: "\$1,200",
      rating: "4.8",
      image: "assets/images/img8.jpg",
      type: "Courses",
    ),
    _CourseItem(
      title: "Business Arabic Course",
      city: "Jeddah",
      duration: "2–12 weeks",
      price: "\$1,000",
      rating: "4.6",
      image: "assets/images/img9.jpg",
      type: "Courses",
    ),
    _CourseItem(
      title: "Cultural Explorer Package",
      city: "Dammam",
      duration: "1–4 weeks",
      price: "\$850",
      rating: "4.7",
      image: "assets/images/img10.jpg",
      type: "Experiences",
    ),
    _CourseItem(
      title: "Desert Stay & Immersion",
      city: "Riyadh",
      duration: "1–4 weeks",
      price: "\$950",
      rating: "4.5",
      image: "assets/images/img7.jpg",
      type: "Stays",
    ),
    _CourseItem(
      title: "Jeddah Heritage Walk",
      city: "Jeddah",
      duration: "2–8 weeks",
      price: "\$700",
      rating: "4.4",
      image: "assets/images/img6.jpg",
      type: "Experiences",
    ),
  ];

  /// FILTERED LIST based on tab + search + dropdowns
  List<_CourseItem> get _filtered {
    return _allItems.where((item) {
      // Tab filter
      final tabName = tabs[selectedTab];
      if (tabName != "All" && item.type != tabName) return false;

      // Search filter
      if (_searchQuery.trim().isNotEmpty) {
        final q = _searchQuery.toLowerCase();
        final matches =
            item.title.toLowerCase().contains(q) ||
            item.city.toLowerCase().contains(q);
        if (!matches) return false;
      }

      // City dropdown filter
      if (selectedCity != "City" && item.city != selectedCity) return false;

      // Duration dropdown filter
      if (selectedDuration != "Duration" && item.duration != selectedDuration)
        return false;

      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      selectedPrice = "Price";
      selectedDuration = "Duration";
      selectedType = "Type";
      selectedCity = "City";
      _searchQuery = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              /// SEARCH
              Search(
                onChanged: (value) {
                  setState(() => _searchQuery = value);
                },
              ),

              const SizedBox(height: 22),

              /// TABS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    tabs.length,
                    (index) => GestureDetector(
                      onTap: () {
                        setState(() => selectedTab = index);
                      },
                      child: _tab(tabs[index], selectedTab == index),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// FILTER TITLE
              Row(
                children: [
                  const Text(
                    "Filters",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: _clearFilters,
                    child: const Text(
                      "Clear",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// DROPDOWNS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _customDropdown(
                      value: selectedPrice,
                      items: const ["Price", "\$500-\$1000", "\$1000-\$2000"],
                      onChanged: (v) {
                        setState(() => selectedPrice = v!);
                      },
                    ),
                    _customDropdown(
                      value: selectedDuration,
                      items: const [
                        "Duration",
                        "1–4 weeks",
                        "2–8 weeks",
                        "2–12 weeks",
                      ],
                      onChanged: (v) {
                        setState(() => selectedDuration = v!);
                      },
                    ),
                    _customDropdown(
                      value: selectedType,
                      items: const ["Type", "Online", "Offline"],
                      onChanged: (v) {
                        setState(() => selectedType = v!);
                      },
                    ),
                    _customDropdown(
                      value: selectedCity,
                      items: const ["City", "Riyadh", "Jeddah", "Dammam"],
                      onChanged: (v) {
                        setState(() => selectedCity = v!);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              /// RESULTS COUNT
              if (_searchQuery.isNotEmpty ||
                  selectedCity != "City" ||
                  selectedDuration != "Duration")
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    "${filtered.length} result${filtered.length == 1 ? '' : 's'} found",
                    style: const TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                ),

              /// FILTERED LIST
              if (filtered.isNotEmpty)
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final item = filtered[index];
                    return CourseCard(
                      title: item.title,
                      city: item.city,
                      duration: item.duration,
                      price: item.price,
                      rating: item.rating,
                      image: item.image,
                    );
                  },
                ),

              /// NO RESULTS
              if (filtered.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 60),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 52,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          _searchQuery.isNotEmpty
                              ? 'No results for "$_searchQuery"'
                              : 'No items match your filters',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: _clearFilters,
                          child: const Text(
                            "Clear filters",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// TAB WIDGET
  Widget _tab(String text, bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: active ? AppColors.themeColor : const Color(0xffF7F7F7),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: active ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// CUSTOM DROPDOWN WIDGET
  Widget _customDropdown({
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xffE5E5E5)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down),
          items: items.map((item) {
            return DropdownMenuItem(value: item, child: Text(item));
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

// =======================
// COURSE CARD
// =======================

class CourseCard extends StatelessWidget {
  final String title;
  final String city;
  final String duration;
  final String price;
  final String rating;
  final String image;

  const CourseCard({
    super.key,
    required this.title,
    required this.city,
    required this.duration,
    required this.price,
    required this.rating,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                PackageDetailsScreen(title: title, image: image, price: price),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xffEEEEEE)),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                image,
                height: 95,
                width: 95,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(city, style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 12),
                  Text(duration),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "From $price",
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const Icon(
                        Icons.star_rounded,
                        color: Color(0xffF5B301),
                        size: 18,
                      ),
                      Text(rating),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
