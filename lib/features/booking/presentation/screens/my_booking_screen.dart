import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/booking_provider.dart';


class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("My Bookings"),
        backgroundColor: Colors.white,
      ),

      body: Consumer<BookingProvider>(
        builder: (
            context,
            bookingProvider,
            child,
            ) {
          final bookings =
              bookingProvider.bookings;

          if (bookings.isEmpty) {
            return const Center(
              child: Text(
                "No bookings yet",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),
            );
          }

          return ListView.builder(
            padding:
            const EdgeInsets.all(16),
            itemCount: bookings.length,
            itemBuilder: (
                context,
                index,
                ) {
              final booking =
              bookings[index];

              return Card(
                margin:
                const EdgeInsets.only(
                  bottom: 16,
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius
                      .circular(16),
                ),
                child: Padding(
                  padding:
                  const EdgeInsets.all(
                      12),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius:
                        BorderRadius
                            .circular(
                            12),
                        child:
                        Image.asset(
                          booking[
                          "image"],
                          width: 80,
                          height: 80,
                          fit: BoxFit
                              .cover,
                        ),
                      ),

                      const SizedBox(
                          width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            Text(
                              booking[
                              "title"],
                              style:
                              const TextStyle(
                                fontWeight:
                                FontWeight.bold,
                                fontSize:
                                16,
                              ),
                            ),

                            const SizedBox(
                                height:
                                6),

                            Text(
                              "\$${booking["price"]}",
                              style:
                              const TextStyle(
                                color: Color(
                                    0xFFFF7A00),
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          bookingProvider
                              .removeBooking(
                              index);
                        },
                        icon: const Icon(
                          Icons.delete,
                          color:
                          Colors.red,
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}