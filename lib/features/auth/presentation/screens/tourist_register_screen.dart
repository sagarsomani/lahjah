import 'package:flutter/material.dart';
import 'package:lahjah_app/features/auth/presentation/screens/select_role_screen.dart';

class TourGuideRegistrationScreen extends StatefulWidget {
  const TourGuideRegistrationScreen({super.key});

  static const String name = '/tour_guide_registration';

  @override
  State<TourGuideRegistrationScreen> createState() =>
      _TourGuideRegistrationScreenState();
}

class _TourGuideRegistrationScreenState
    extends State<TourGuideRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  /// CONTROLLERS
  final fullNameController = TextEditingController();
  final mobileController = TextEditingController();
  final nationalIdController = TextEditingController();

  final additionalDestinationsController =
  TextEditingController();

  final individualPriceController =
  TextEditingController();

  final groupPriceController =
  TextEditingController();

  /// DESTINATIONS
  final List<String> destinations = [
    'Historic Jeddah',
    'AlUla',
    'Abha',
    'Riyadh',
    'Taif',
    'Diriyah',
    'Red Sea destinations',
  ];

  List<String> selectedDestinations = [];

  /// TOUR TYPES
  bool halfDay = false;
  bool fullDay = false;
  bool privateTour = false;

  /// COLORS
  /// COLORS
  final primaryColor = const Color(0xff054727);
  final secondaryColor = const Color(0xff024a14);
  final accentColor = const Color(0xffA5D6A7);
  final backgroundColor = const Color(0xffF5F7FA);
  final cardColor = Colors.white;
  final textDark = const Color(0xff051C3E);
  final borderColor = const Color(0xffD9E2F2);

  @override
  void dispose() {
    fullNameController.dispose();
    mobileController.dispose();
    nationalIdController.dispose();
    additionalDestinationsController.dispose();
    individualPriceController.dispose();
    groupPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: backgroundColor,
        surfaceTintColor: backgroundColor,
        title: Text(
          "Tour Guide Registration",
          style: TextStyle(
            color: textDark,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (
            didPop,
            result,
            ) {
          if (!didPop) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    SelectRoleScreen(),
              ),
            );
          }
        },

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  /// HEADER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(
                      24,
                    ),
                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(
                        28,
                      ),
                      gradient: LinearGradient(
                        begin:
                        Alignment.topLeft,
                        end: Alignment
                            .bottomRight,
                        colors: [
                          primaryColor,
                          secondaryColor,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor
                              .withOpacity(.18),
                          blurRadius: 20,
                          offset:
                          const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [
                        Icon(
                          Icons.travel_explore,
                          color: accentColor,
                          size: 50,
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        const Text(
                          "Join as a Professional Tour Guide",
                          style: TextStyle(
                            color:
                            Colors.white,
                            fontSize: 24,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        const Text(
                          "Provide premium tourism experiences and guide visitors across Saudi Arabia.",
                          style: TextStyle(
                            color:
                            Colors.white,
                            height: 1.6,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// PERSONAL INFO
                  _sectionTitle(
                    "Personal Information",
                  ),

                  const SizedBox(height: 18),

                  _buildTextField(
                    controller:
                    fullNameController,
                    hint:
                    "Enter full name",
                    icon:
                    Icons.person_outline,
                    validator: (value) {
                      if (value == null ||
                          value
                              .trim()
                              .isEmpty) {
                        return "Please enter full name";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  _buildTextField(
                    controller:
                    mobileController,
                    hint: "05XXXXXXXX",
                    icon:
                    Icons.phone_outlined,
                    keyboardType:
                    TextInputType.phone,
                    validator: (value) {
                      if (value == null ||
                          value
                              .trim()
                              .isEmpty) {
                        return "Please enter mobile number";
                      }

                      if (!RegExp(
                        r'^05\d{8}$',
                      ).hasMatch(value)) {
                        return "Invalid mobile number";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  _buildTextField(
                    controller:
                    nationalIdController,
                    hint:
                    "Enter national ID number",
                    icon:
                    Icons.badge_outlined,
                    keyboardType:
                    TextInputType.number,
                    validator: (value) {
                      if (value == null ||
                          value
                              .trim()
                              .isEmpty) {
                        return "Please enter national ID";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 30),

                  /// DESTINATIONS
                  _sectionTitle(
                    "Tourist Destinations Covered",
                  ),

                  const SizedBox(height: 16),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: destinations.map((
                        item,
                        ) {
                      final selected =
                      selectedDestinations
                          .contains(item);

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (selected) {
                              selectedDestinations
                                  .remove(
                                item,
                              );
                            } else {
                              selectedDestinations
                                  .add(
                                item,
                              );
                            }
                          });
                        },

                        child:
                        AnimatedContainer(
                          duration:
                          const Duration(
                            milliseconds:
                            250,
                          ),
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),

                          decoration:
                          BoxDecoration(
                            color: selected
                                ? primaryColor
                                : Colors
                                .white,

                            borderRadius:
                            BorderRadius.circular(
                              40,
                            ),

                            border: Border.all(
                              color: selected
                                  ? primaryColor
                                  : borderColor,
                            ),
                          ),

                          child: Text(
                            item,
                            style:
                            TextStyle(
                              color: selected
                                  ? Colors
                                  .white
                                  : textDark,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 18),

                  TextFormField(
                    controller:
                    additionalDestinationsController,
                    maxLines: 4,
                    decoration:
                    _inputDecoration(
                      "Enter additional tourism locations",
                      Icons
                          .location_on_outlined,
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// PRICING SECTION
                  _sectionTitle(
                    "Tour Pricing",
                  ),

                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.all(
                      20,
                    ),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius:
                      BorderRadius.circular(
                        28,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(
                            .04,
                          ),
                          blurRadius: 18,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        _buildTextField(
                          controller:
                          individualPriceController,
                          hint:
                          "Price per Individual Guest (SAR)",
                          icon: Icons
                              .attach_money_outlined,
                          keyboardType:
                          TextInputType
                              .number,
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        _buildTextField(
                          controller:
                          groupPriceController,
                          hint:
                          "Price for Groups (SAR)",
                          icon: Icons
                              .groups_outlined,
                          keyboardType:
                          TextInputType
                              .number,
                        ),

                        const SizedBox(
                          height: 24,
                        ),

                        Align(
                          alignment:
                          Alignment
                              .centerLeft,
                          child: Text(
                            "Tour Types",
                            style:
                            TextStyle(
                              color:
                              textDark,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 16,
                        ),

                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            _tourChip(
                              title:
                              "Half-day tour",
                              selected:
                              halfDay,
                              onTap: () {
                                setState(() {
                                  halfDay =
                                  !halfDay;
                                });
                              },
                            ),

                            _tourChip(
                              title:
                              "Full-day tour",
                              selected:
                              fullDay,
                              onTap: () {
                                setState(() {
                                  fullDay =
                                  !fullDay;
                                });
                              },
                            ),

                            _tourChip(
                              title:
                              "Private tour",
                              selected:
                              privateTour,
                              onTap: () {
                                setState(() {
                                  privateTour =
                                  !privateTour;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// SUBMIT BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 58,

                    child: FilledButton(
                      style:
                      FilledButton.styleFrom(
                        backgroundColor:
                        primaryColor,

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            20,
                          ),
                        ),
                      ),

                      onPressed: submitForm,

                      child: const Text(
                        "Submit Application",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight:
                          FontWeight.bold,
                          color:
                          Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// SECTION TITLE
  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: textDark,
      ),
    );
  }

  /// TEXT FIELD
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,

      style: TextStyle(
        color: textDark,
      ),

      decoration: _inputDecoration(
        hint,
        icon,
      ),
    );
  }

  /// INPUT DECORATION
  InputDecoration _inputDecoration(
      String hint,
      IconData icon,
      ) {
    return InputDecoration(
      hintText: hint,

      hintStyle: const TextStyle(
        color: Colors.grey,
      ),

      prefixIcon: Icon(
        icon,
        color: primaryColor,
      ),

      filled: true,
      fillColor: cardColor,

      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      border: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(22),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(22),
        borderSide: BorderSide(
          color: borderColor,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(22),
        borderSide: BorderSide(
          color: primaryColor,
          width: 1.5,
        ),
      ),
    );
  }

  /// TOUR CHIP
  Widget _tourChip({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 250,
        ),

        padding:
        const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 14,
        ),

        decoration: BoxDecoration(
          color: selected
              ? accentColor
              : backgroundColor,

          borderRadius:
          BorderRadius.circular(40),

          border: Border.all(
            color: selected
                ? accentColor
                : borderColor,
          ),
        ),

        child: Text(
          title,
          style: TextStyle(
            color: selected
                ? Colors.white
                : textDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// SUBMIT
  void submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,

        builder: (_) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(
                24,
              ),
            ),

            title: const Text(
              "Application Submitted",
              style: TextStyle(
                fontWeight:
                FontWeight.bold,
              ),
            ),

            content: const Text(
              "Your tour guide application has been submitted successfully.",
            ),

            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },

                child: Text(
                  "Close",
                  style: TextStyle(
                    color: primaryColor,
                  ),
                ),
              ),
            ],
          );
        },
      );
    }
  }
}