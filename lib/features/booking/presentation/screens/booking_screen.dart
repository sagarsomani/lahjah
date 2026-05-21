import 'package:flutter/material.dart';
import 'checkout_screen.dart';

class BookingScreen extends StatefulWidget {
  final String title;
  final String image;
  final String price;
  const BookingScreen({
    super.key,
    required this.title,
    required this.image,
    required this.price,
  });
  static const String name = '/booking-screen';
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String selectedRoom = "Shared Room";
  bool cityTour = true;
  bool heritageVisit = false;
  int get roomPrice {
    switch (selectedRoom) {
      case "Private Room":
        return 800;
      case "Homestay":
        return 600;
      default:
        return 400;
    }
  }

  int get extrasPrice {
    int total = 0;
    if (cityTour) total += 50;
    if (heritageVisit) total += 40;
    return total;
  }

  int get packagePrice {
    return int.parse(widget.price.replaceAll(RegExp(r'[^0-9]'), ''));
  }

  int get totalPrice {
    return packagePrice + roomPrice + extrasPrice;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Customize your package",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Accommodation",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            RadioListTile(
              value: "Shared Room",
              groupValue: selectedRoom,
              onChanged: (value) {
                setState(() {
                  selectedRoom = value!;
                });
              },
              title: const Text("Shared Room"),
              secondary: const Text("\$400"),
            ),
            RadioListTile(
              value: "Private Room",
              groupValue: selectedRoom,
              onChanged: (value) {
                setState(() {
                  selectedRoom = value!;
                });
              },
              title: const Text("Private Room"),
              secondary: const Text("\$800"),
            ),
            RadioListTile(
              value: "Homestay",
              groupValue: selectedRoom,
              onChanged: (value) {
                setState(() {
                  selectedRoom = value!;
                });
              },
              title: const Text("Homestay"),
              secondary: const Text("\$600"),
            ),
            const SizedBox(height: 24),
            const Text(
              "Add Experiences",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            CheckboxListTile(
              value: cityTour,
              onChanged: (value) {
                setState(() {
                  cityTour = value!;
                });
              },
              title: const Text("City Tour"),
              secondary: const Text("\$50"),
            ),
            CheckboxListTile(
              value: heritageVisit,
              onChanged: (value) {
                setState(() {
                  heritageVisit = value!;
                });
              },
              title: const Text("Heritage Visit"),
              secondary: const Text("\$40"),
            ),
            const Spacer(),
            Text(
              "Total: \$$totalPrice",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF7A00),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7A00),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CheckoutScreen(
                        title: widget.title,
                        image: widget.image,
                        totalPrice: totalPrice,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Continue",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
