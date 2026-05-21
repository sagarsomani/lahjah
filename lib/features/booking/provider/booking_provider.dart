import 'package:flutter/material.dart';

class BookingProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _bookings = [];

  List<Map<String, dynamic>> get bookings => _bookings;

  void addBooking({
    required String title,
    required String image,
    required int totalPrice,
  }) {
    _bookings.add({
      "title": title,
      "image": image,
      "price": totalPrice,
      "date": DateTime.now(),
    });

    notifyListeners();
  }

  void removeBooking(int index) {
    _bookings.removeAt(index);
    notifyListeners();
  }
}