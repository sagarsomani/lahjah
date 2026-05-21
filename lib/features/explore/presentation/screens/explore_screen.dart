import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../Home/presentation/widgets/serach_screen.dart';
import '../../../package/presentation/screens/package_details_screens.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  static const String name = '/explore';

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {

  /// SELECTED TAB
  int selectedTab = 0;

  /// DROPDOWN VALUES
  String selectedPrice = "Price";
  String selectedDuration = "Duration";
  String selectedType = "Type";
  String selectedCity = "City";

  final List<String> tabs = [
    "All",
    "Courses",
    "Stays",
    "Experiences",
  ];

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
              const SizedBox(height: 12),

              /// SEARCH
                  Search(),



              const SizedBox(height: 22),

              /// TABS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: List.generate(
                    tabs.length,
                        (index) => GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTab = index;
                        });
                      },

                      child: tab(
                        tabs[index],
                        selectedTab == index,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// FILTER TITLE
              Row(
                children: const [
                  Text(
                    "Filters",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  Spacer(),

                  Text(
                    "Clear",
                    style: TextStyle(
                      color: Colors.grey,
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

                    /// PRICE
                    customDropdown(
                      value: selectedPrice,
                      items: const [
                        "Price",
                        "\$500-\$1000",
                        "\$1000-\$2000",
                      ],
                      onChanged: (v) {
                        setState(() {
                          selectedPrice = v!;
                        });
                      },
                    ),

                    /// DURATION
                    customDropdown(
                      value: selectedDuration,
                      items: const [
                        "Duration",
                        "1-4 Weeks",
                        "2-8 Weeks",
                        "2-12 Weeks",
                      ],
                      onChanged: (v) {
                        setState(() {
                          selectedDuration = v!;
                        });
                      },
                    ),

                    /// TYPE
                    customDropdown(
                      value: selectedType,
                      items: const [
                        "Type",
                        "Online",
                        "Offline",
                      ],
                      onChanged: (v) {
                        setState(() {
                          selectedType = v!;
                        });
                      },
                    ),

                    /// CITY
                    customDropdown(
                      value: selectedCity,
                      items: const [
                        "City",
                        "Riyadh",
                        "Jeddah",
                        "Dammam",
                      ],
                      onChanged: (v) {
                        setState(() {
                          selectedCity = v!;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              /// LIST
              const CourseCard(
                title: "Intensive Arabic Program",
                city: "Riyadh",
                duration: "2–8 weeks",
                price: "\$1,200",
                rating: "4.8",
                image: "assets/images/img8.jpg",
              ),

              const SizedBox(height: 16),

              const CourseCard(
                title: "Business Arabic Course",
                city: "Jeddah",
                duration: "2–12 weeks",
                price: "\$1,000",
                rating: "4.6",
                image: "assets/images/img9.jpg",
              ),

              const SizedBox(height: 16),

              const CourseCard(
                title: "Cultural Explorer Package",
                city: "Dammam",
                duration: "1–4 weeks",
                price: "\$850",
                rating: "4.7",
                image: "assets/images/img10.jpg",
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// TAB
  Widget tab(String text, bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 10),

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        color: active
            ? AppColors.themeColor
            : const Color(0xffF7F7F7),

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

  /// CUSTOM DROPDOWN
  Widget customDropdown({
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xffE5E5E5),
        ),
      ),

      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down),

          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item),
            );
          }).toList(),

          onChanged: onChanged,
        ),
      ),
    );
  }
}

/// =======================
/// COURSE CARD
/// =======================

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
            builder: (_) => PackageDetailsScreen(
              title: title,
              image: image,
              price: "\$1200",
            ),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xffEEEEEE),
          ),
        ),

        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(image,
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

                  Text(
                    city,
                    style: const TextStyle(
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(duration),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "From $price",
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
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