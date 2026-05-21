import 'package:flutter/material.dart';
import 'package:lahjah_app/shared/presentation/screens/main_nav_holder_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const String name = '/onboard_screen';
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int selectedIndex = -1;

  final List<Map<String, dynamic>> goals = [
    {
      "title": "Fluency",
      "subtitle": "Become confident in speaking Arabic",
      "icon": Icons.language,
    },
    {
      "title": "Business",
      "subtitle": "Learn Arabic for professional use",
      "icon": Icons.work_outline,
    },
    {
      "title": "Travel",
      "subtitle": "Enjoy culture and local experiences",
      "icon": Icons.flight_takeoff,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 60),

            Text(
              "What is Your Goal?",
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Text(
              "This help us personalize your experience",
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 16,color: Colors.grey),
            ),

            const SizedBox(height: 10),


            Expanded(
              child: GridView.builder(
                itemCount: goals.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  mainAxisSpacing: 16,
                  childAspectRatio: 2.5,
                ),
                itemBuilder: (context, index) {
                  final item = goals[index];
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedIndex = index);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.colorScheme.primary.withOpacity(0.1)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? theme.colorScheme.primary
                              : Colors.grey.shade300,
                          width: 1.5,
                        ),
                        boxShadow: [
                          if (!isSelected)
                            const BoxShadow(
                              blurRadius: 10,
                              color: Colors.black12,
                            )
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            item["icon"],
                            size: 40,
                            color: theme.colorScheme.primary,
                          ),

                          const SizedBox(width: 16),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Text(
                                  item["title"],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item["subtitle"],
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          if (isSelected)
                            Icon(
                              Icons.check_circle,
                              color: theme.colorScheme.primary,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            FilledButton(
              onPressed: selectedIndex == -1
                  ? null
                  : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MainNavHolderScreen(),
                  ),
                );
              },
              child: const Text("Continue"),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}