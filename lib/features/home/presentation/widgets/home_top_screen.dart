import 'package:flutter/material.dart';
class HomeTopScreen extends StatelessWidget {
  const HomeTopScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.location_on_outlined,
          size: 20,
          color: Colors.black87,
        ),

        const SizedBox(width: 6),

        const Text(
          "Riyadh, Saudi Arabia",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),

        const Spacer(),

        Container(
          height: 36,
          width: 36,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            size: 24,
          ),
        ),
      ],
    );
  }
}