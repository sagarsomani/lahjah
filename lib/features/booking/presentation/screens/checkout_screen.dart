import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/booking_provider.dart';
import 'confirmation_screen.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({
    super.key,
    required this.title,
    required this.image,
    required this.totalPrice,
  });

  static const String name =
      '/checkout-screen';

  final String title;
  final String image;
  final int totalPrice;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title:
        const Text("Booking Summary"),
        backgroundColor:
        Colors.white,
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius:
                  BorderRadius
                      .circular(12),
                  child: Image.asset(
                    image,
                    width: 80,
                    height: 80,
                    fit:
                    BoxFit.cover,
                  ),
                ),

                const SizedBox(
                    width: 12),

                Expanded(
                  child: Text(
                    title,
                    style:
                    const TextStyle(
                      fontWeight:
                      FontWeight
                          .bold,
                      fontSize:
                      18,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
                height: 30),

            const Text(
                "Program Fee   \$1200"),
            const SizedBox(
                height: 10),
            const Text(
                "Accommodation Included"),
            const SizedBox(
                height: 10),
            const Text(
                "Experiences Included"),

            const Divider(
                height: 40),

            Row(
              mainAxisAlignment:
              MainAxisAlignment
                  .spaceBetween,
              children: [
                const Text(
                  "Total",
                  style:
                  TextStyle(
                    fontSize:
                    20,
                    fontWeight:
                    FontWeight
                        .bold,
                  ),
                ),
                Text(
                  "\$$totalPrice",
                  style:
                  const TextStyle(
                    fontSize:
                    20,
                    fontWeight:
                    FontWeight
                        .bold,
                    color: Color(
                        0xFFFF7A00),
                  ),
                ),
              ],
            ),

            const Spacer(),

            SizedBox(
              width:
              double.infinity,
              height: 56,
              child:
              ElevatedButton(
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  const Color(
                      0xFFFF7A00),
                ),
                onPressed: () {
                  context.read<BookingProvider>().addBooking(
                    title: title,
                    image: image,
                    totalPrice: totalPrice,
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ConfirmationScreen(
                        title: title,
                        image: image,
                      ),
                    ),
                  );
                },
                child:
                const Text(
                  "Pay Now",
                  style:
                  TextStyle(
                    color: Colors
                        .white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}