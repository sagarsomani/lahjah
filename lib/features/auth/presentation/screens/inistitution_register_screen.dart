import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lahjah_app/features/auth/presentation/screens/select_role_screen.dart';

class InstituteRegistrationScreen extends StatefulWidget {
  const InstituteRegistrationScreen({super.key});

  static const String name = '/institute_registration';

  @override
  State<InstituteRegistrationScreen> createState() =>
      _InstituteRegistrationScreenState();
}

class _InstituteRegistrationScreenState
    extends State<InstituteRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  /// DARK GREEN THEME
  final primaryColor = const Color(0xff14532D);
  final secondaryColor = const Color(0xff166534);
  final backgroundColor = const Color(0xffECFDF5);
  final accentColor = const Color(0xff22C55E);

  /// CONTROLLERS
  final instituteNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final aboutController = TextEditingController();

  final websiteController = TextEditingController();
  final instagramController = TextEditingController();
  final linkedinController = TextEditingController();
  final twitterController = TextEditingController();
  final mapsController = TextEditingController();

  /// DROPDOWN VALUES
  String? selectedCity;

  final List<String> cities = [
    'Jeddah',
    'Riyadh',
    'Makkah',
    'Dammam',
    'Taif',
    'Abha',
    'AlUla',
  ];

  final List<String> courses = [
    'Intensive Immersion',
    'Business Arabic',
    'Culture Explorer',
  ];

  final List<String> audiences = [
    'Children',
    'Students',
    'Employees',
    'Tourists',
    'Expats',
    'Business Professionals',
  ];

  List<String> selectedCourses = [];
  List<String> selectedAudiences = [];

  /// IMAGES
  File? logoImage;
  List<File> instituteImages = [];

  bool agreeTerms = false;

  /// PICK LOGO
  Future<void> pickLogo() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (picked != null) {
      setState(() {
        logoImage = File(picked.path);
      });
    }
  }

  /// PICK MULTIPLE IMAGES
  Future<void> pickInstituteImages() async {
    final pickedFiles = await ImagePicker().pickMultiImage(
      imageQuality: 80,
    );

    if (pickedFiles.isNotEmpty) {
      if (pickedFiles.length + instituteImages.length > 10) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Maximum 10 images allowed"),
          ),
        );
        return;
      }

      setState(() {
        instituteImages.addAll(
          pickedFiles.map((e) => File(e.path)).toList(),
        );
      });
    }
  }

  @override
  void dispose() {
    instituteNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    aboutController.dispose();
    websiteController.dispose();
    instagramController.dispose();
    linkedinController.dispose();
    twitterController.dispose();
    mapsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Directionality(
      textDirection: TextDirection.ltr,

      child: Scaffold(
        backgroundColor: backgroundColor,

        appBar: AppBar(
          elevation: 0,
          backgroundColor: backgroundColor,
          surfaceTintColor: backgroundColor,
          centerTitle: true,

          title: Text(
            "Institute Registration",
            style: TextStyle(
              fontWeight: FontWeight.w700,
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
                  builder: (contex) =>
                  const SelectRoleScreen(),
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
                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(24),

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
                            "Institute & Training Center Registration",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "Join our platform and connect with students, tourists, visitors, and learners through professional educational and training services.",
                            style: theme
                                .textTheme.bodyMedium
                                ?.copyWith(
                              color: Colors.white70,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// BASIC INFO
                    _sectionTitle("Basic Information"),

                    const SizedBox(height: 16),

                    _buildTextField(
                      controller:
                      instituteNameController,
                      hint:
                      "Institute or Center Name",
                      icon:
                      Icons.school_outlined,
                    ),

                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: phoneController,
                      hint: "Contact Number",
                      icon:
                      Icons.phone_outlined,
                    ),

                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: emailController,
                      hint: "Email Address",
                      icon:
                      Icons.email_outlined,
                    ),

                    const SizedBox(height: 16),

                    DropdownButtonFormField<String>(
                      value: selectedCity,

                      decoration:
                      _inputDecoration(
                        "Select City",
                        Icons
                            .location_city_outlined,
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
                    ),

                    const SizedBox(height: 28),

                    /// SERVICES
                    _sectionTitle(
                      "Educational Services",
                    ),

                    const SizedBox(height: 18),

                    _multiSelectWidget(
                      title:
                      "Courses or Programs Offered",
                      items: courses,
                      selectedItems:
                      selectedCourses,
                    ),

                    const SizedBox(height: 20),

                    _multiSelectWidget(
                      title: "Target Audience",
                      items: audiences,
                      selectedItems:
                      selectedAudiences,
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: aboutController,
                      maxLines: 5,

                      decoration:
                      _inputDecoration(
                        "Write a short description about the institute and its services",
                        Icons
                            .description_outlined,
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// MEDIA
                    _sectionTitle(
                      "Institute Photos & Logo",
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Upload professional photos representing the institute, classrooms, activities, and learning environment.",
                      style:
                      theme.textTheme.bodySmall,
                    ),

                    const SizedBox(height: 20),

                    /// LOGO
                    GestureDetector(
                      onTap: pickLogo,

                      child: Container(
                        height: 120,
                        width: 120,

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius:
                          BorderRadius.circular(
                            22,
                          ),

                          border: Border.all(
                            color:
                            Colors.grey.shade300,
                          ),
                        ),

                        child: logoImage == null
                            ? Column(
                          mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                          children: [
                            Icon(
                              Icons
                                  .cloud_upload_outlined,
                              size: 34,
                              color:
                              primaryColor,
                            ),

                            const SizedBox(
                                height: 8),

                            Text(
                              "Upload Logo",
                              style: TextStyle(
                                color:
                                primaryColor,
                              ),
                            ),
                          ],
                        )
                            : ClipRRect(
                          borderRadius:
                          BorderRadius
                              .circular(
                            22,
                          ),

                          child: Image.file(
                            logoImage!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// MULTIPLE IMAGES
                    GestureDetector(
                      onTap: pickInstituteImages,

                      child: Container(
                        width: double.infinity,

                        padding:
                        const EdgeInsets.all(
                          24,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius:
                          BorderRadius.circular(
                            22,
                          ),

                          border: Border.all(
                            color:
                            Colors.grey.shade300,
                          ),
                        ),

                        child: Column(
                          children: [
                            Icon(
                              Icons
                                  .upload_file_outlined,
                              size: 40,
                              color: primaryColor,
                            ),

                            const SizedBox(
                                height: 10),

                            Text(
                              "Drag & Drop or Upload Images",
                              style: TextStyle(
                                fontWeight:
                                FontWeight.w600,
                                color: primaryColor,
                              ),
                            ),

                            const SizedBox(height: 6),

                            const Text(
                              "JPG, PNG, WEBP • Max 10 Images",
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// TERMS
                    Container(
                      padding: const EdgeInsets.all(
                        14,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(
                          18,
                        ),
                      ),

                      child: CheckboxListTile(
                        value: agreeTerms,
                        activeColor: primaryColor,
                        contentPadding:
                        EdgeInsets.zero,

                        title: const Text(
                          "I agree to the platform terms and conditions",
                        ),

                        onChanged: (value) {
                          setState(() {
                            agreeTerms =
                                value ?? false;
                          });
                        },
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// BUTTON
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
                              18,
                            ),
                          ),
                        ),

                        onPressed: submitForm,

                        child: const Text(
                          "Register Institute",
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
      ),
    );
  }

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

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextFormField(
      controller: controller,

      decoration: _inputDecoration(
        hint,
        icon,
      ),
    );
  }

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

  Widget _multiSelectWidget({
    required String title,
    required List<String> items,
    required List<String> selectedItems,
  }) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        Text(
          title,

          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: primaryColor,
          ),
        ),

        const SizedBox(height: 12),

        Wrap(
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
                  BorderRadius.circular(
                    50,
                  ),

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

                    fontWeight:
                    FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void submitForm() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Institute Registered Successfully",
        ),
      ),
    );
  }
}