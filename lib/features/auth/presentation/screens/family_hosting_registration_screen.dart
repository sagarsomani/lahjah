import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lahjah_app/features/auth/presentation/screens/select_role_screen.dart';

class FamilyHostingRegistrationScreen extends StatefulWidget {
  const FamilyHostingRegistrationScreen({super.key});

  static const String name = '/family_hosting_registration';

  @override
  State<FamilyHostingRegistrationScreen> createState() =>
      _FamilyHostingRegistrationScreenState();
}

class _FamilyHostingRegistrationScreenState
    extends State<FamilyHostingRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  /// GREEN THEME COLORS
  /// DARK GREEN THEME COLORS
  final primaryColor = const Color(0xff14532D);
  final secondaryColor = const Color(0xff166534);
  final backgroundColor = const Color(0xffECFDF5);
  final accentColor = const Color(0xff22C55E);

  /// CONTROLLERS
  final familyNameController = TextEditingController();
  final mobileController = TextEditingController();
  final guestController = TextEditingController();
  final aboutController = TextEditingController();

  /// CITY
  String? selectedCity;

  final List<String> cities = [
    'Jeddah',
    'Riyadh',
    'Dammam',
  ];

  /// HOSTING TYPES
  final List<String> hostingTypes = [
    'Traditional Meals',
    'Home Hosting',
    'Cultural Gatherings',
    'Local Tours',
    'Saudi Traditions Experience',
    'Family Activities',
  ];

  List<String> selectedHostingTypes = [];

  /// LANGUAGES
  final List<String> languages = [
    'Arabic',
    'English',
    'French',
    'Urdu',
  ];

  List<String> selectedLanguages = [];

  /// IMAGES
  List<File> uploadedImages = [];

  /// PICK IMAGES
  Future<void> pickImages() async {
    final pickedFiles = await ImagePicker().pickMultiImage(
      imageQuality: 80,
    );

    if (pickedFiles.isNotEmpty) {
      if (pickedFiles.length + uploadedImages.length > 10) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Maximum 10 images allowed"),
          ),
        );
        return;
      }

      final files = pickedFiles.map((e) => File(e.path)).toList();

      for (var file in files) {
        final sizeInMB = await file.length() / (1024 * 1024);

        if (sizeInMB > 5) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                "Each image must be less than 5MB",
              ),
            ),
          );
          return;
        }
      }

      setState(() {
        uploadedImages.addAll(files);
      });
    }
  }

  @override
  void dispose() {
    familyNameController.dispose();
    mobileController.dispose();
    guestController.dispose();
    aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        surfaceTintColor: backgroundColor,
        centerTitle: true,
        title: Text(
          "Family Hosting Registration",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
      ),

      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const SelectRoleScreen(),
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
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// HEADER CARD
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),

                      gradient: LinearGradient(
                        colors: [
                          primaryColor,
                          secondaryColor,
                        ],
                      ),
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "Become a Local Host",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Share authentic Saudi hospitality, cultural experiences, and memorable family hosting activities with visitors and tourists.",
                          style:
                          theme.textTheme.bodyMedium
                              ?.copyWith(
                            color: Colors.white70,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// FAMILY NAME
                  _buildTextField(
                    controller: familyNameController,
                    hint: "Enter family name",
                    icon: Icons.family_restroom_outlined,
                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return "Please enter family name";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  /// MOBILE NUMBER
                  _buildTextField(
                    controller: mobileController,
                    hint: "05XXXXXXXX",
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return "Please enter mobile number";
                      }

                      if (!RegExp(r'^05\d{8}$')
                          .hasMatch(value)) {
                        return "Enter valid Saudi mobile number";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  /// CITY
                  DropdownButtonFormField<String>(
                    value: selectedCity,

                    decoration: _inputDecoration(
                      "Select City",
                      Icons.location_city_outlined,
                    ),

                    items: cities.map((city) {
                      return DropdownMenuItem(
                        value: city,
                        child: Text(city),
                      );
                    }).toList(),

                    onChanged: (value) {
                      setState(() {
                        selectedCity = value;
                      });
                    },

                    validator: (value) {
                      if (value == null) {
                        return "Please select city";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 24),

                  /// HOSTING EXPERIENCE TYPES
                  _sectionTitle(
                    "Hosting Experience Types",
                  ),

                  const SizedBox(height: 14),

                  _multiSelectWidget(
                    items: hostingTypes,
                    selectedItems:
                    selectedHostingTypes,
                  ),

                  const SizedBox(height: 24),

                  /// MAX GUESTS
                  _buildTextField(
                    controller: guestController,
                    hint: "Maximum Number of Guests",
                    icon: Icons.groups_outlined,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return "Please enter guest limit";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 24),

                  /// LANGUAGES
                  _sectionTitle("Available Languages"),

                  const SizedBox(height: 14),

                  _multiSelectWidget(
                    items: languages,
                    selectedItems:
                    selectedLanguages,
                  ),

                  const SizedBox(height: 24),

                  /// ABOUT
                  TextFormField(
                    controller: aboutController,
                    maxLines: 5,

                    decoration: _inputDecoration(
                      "Write a short description about the family and the hosting experience.",
                      Icons.description_outlined,
                    ),
                  ),

                  const SizedBox(height: 32),

                  /// IMAGE SECTION
                  _sectionTitle(
                    "Accommodation & Hosting Photos",
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Upload clear photos of the house, guest rooms, seating areas, hospitality setup, or family activities.",
                    style: theme.textTheme.bodySmall,
                  ),

                  const SizedBox(height: 20),

                  /// UPLOAD AREA
                  GestureDetector(
                    onTap: pickImages,

                    child: Container(
                      width: double.infinity,

                      padding:
                      const EdgeInsets.symmetric(
                        vertical: 35,
                        horizontal: 20,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(24),

                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),

                      child: Column(
                        children: [
                          Icon(
                            Icons.cloud_upload_outlined,
                            size: 44,
                            color: primaryColor,
                          ),

                          const SizedBox(height: 12),

                          Text(
                            "Drag & Drop Images",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                              FontWeight.w600,
                              color: primaryColor,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            "JPG, PNG, WEBP • Max 10 Images",
                          ),

                          const SizedBox(height: 18),

                          FilledButton(
                            style:
                            FilledButton.styleFrom(
                              backgroundColor:
                              primaryColor,
                            ),

                            onPressed: pickImages,

                            child: const Text(
                              "Add Photos",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  /// IMAGE GRID
                  GridView.builder(
                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    itemCount: uploadedImages.length,

                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),

                    itemBuilder: (context, index) {
                      return Stack(
                        children: [
                          ClipRRect(
                            borderRadius:
                            BorderRadius.circular(18),

                            child: Image.file(
                              uploadedImages[index],
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),

                          Positioned(
                            top: 6,
                            right: 6,

                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  uploadedImages
                                      .removeAt(index);
                                });
                              },

                              child: Container(
                                padding:
                                const EdgeInsets.all(4),

                                decoration:
                                const BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),

                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 32),

                  /// SUBMIT BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 58,

                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: primaryColor,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(18),
                        ),
                      ),

                      onPressed: submitForm,

                      child: const Text(
                        "Submit Registration",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight:
                          FontWeight.bold,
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
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: primaryColor,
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

      prefixIcon: Icon(
        icon,
        color: primaryColor,
      ),

      filled: true,
      fillColor: Colors.white,

      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 18,
      ),

      border: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(18),

        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(18),

        borderSide: BorderSide(
          color: primaryColor,
        ),
      ),
    );
  }

  /// MULTI SELECT
  Widget _multiSelectWidget({
    required List<String> items,
    required List<String> selectedItems,
  }) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,

      children: items.map((item) {
        final selected =
        selectedItems.contains(item);

        return GestureDetector(
          onTap: () {
            setState(() {
              if (selected) {
                selectedItems.remove(item);
              } else {
                selectedItems.add(item);
              }
            });
          },

          child: Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),

            decoration: BoxDecoration(
              color: selected
                  ? primaryColor
                  : Colors.white,

              borderRadius:
              BorderRadius.circular(50),

              border: Border.all(
                color: selected
                    ? primaryColor
                    : Colors.grey.shade300,
              ),
            ),

            child: Text(
              item,

              style: TextStyle(
                color: selected
                    ? Colors.white
                    : primaryColor,

                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  /// SUBMIT
  void submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Registration Submitted Successfully",
          ),
        ),
      );
    }
  }
}