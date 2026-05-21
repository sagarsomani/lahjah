import 'package:flutter/material.dart';
import 'package:lahjah_app/features/auth/presentation/screens/family_hosting_registration_screen.dart';
import 'package:lahjah_app/features/auth/presentation/screens/inistitution_register_screen.dart';
import 'package:lahjah_app/features/auth/presentation/screens/tourist_register_screen.dart';

import 'onboarding_screen.dart';

class SelectRoleScreen extends StatefulWidget {
  const SelectRoleScreen({super.key});

  static const String name = "/select_role";

  @override
  State<SelectRoleScreen> createState() => _SelectRoleScreenState();
}

class _SelectRoleScreenState extends State<SelectRoleScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Who are you?",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Choose your account type to continue",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
        
                const SizedBox(height: 50),
        
                /// HOSTER BUTTON
                _roleButton(
                  icon: Icons.home_work_rounded,
                  title: "Hoster",
                  subtitle: "Create events & host people",
                  color: const Color(0xFF6C63FF),
                  onTap: _familyhostingregister,
                ),
        
                const SizedBox(height: 20),
        
                /// USER BUTTON
                _roleButton(
                  icon: Icons.person_rounded,
                  title: "User",
                  subtitle: "Join events & explore",
                  color: const Color(0xFFFF8A65),
                  onTap: _useroption,
                ),
                const SizedBox(height: 20),
                _roleButton(
                  icon: Icons.person_rounded,
                  title: "Tour guide",
                  subtitle: "guide all the tourist",
                  color: const Color(0xFFFF8A65),
                  onTap: _tourGuideRegistration,
                ),
                const SizedBox(height: 20),
                _roleButton(
                  icon: Icons.home_max_outlined,
                  title: "Arabic Center",
                  subtitle: "Teaching Arabic language and culture.",
                  color: const Color(0xFFFF8A65),
                  onTap: _inistituteregister,
                ),

                const SizedBox(height: 20),
                Center(
                  child: Text(
                    "Select one to continue",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
        
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

    );
  }
  void  _tourGuideRegistration() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const  TourGuideRegistrationScreen(),
      ),
    );
  }
  void _inistituteregister() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const InstituteRegistrationScreen(),
      ),
    );
  }
  void _familyhostingregister() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const FamilyHostingRegistrationScreen(),
      ),
    );
  }

  void _useroption() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const OnboardingScreen(),
      ),
    );
  }

  Widget _roleButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [

            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                icon,
                color: color,
                size: 34,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey.shade400,
              size: 20,
            ),
          ],
        ),
      ),
    );

  }

}

