import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isEdit = false;

  File? image;

  final nameController = TextEditingController(text: "");

  final primaryPhoneController = TextEditingController(text: "");

  final emailController = TextEditingController(text: "");

  final addressController = TextEditingController(text: "");

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });
    }
  }

  void toggleEdit() {
    setState(() {
      isEdit = !isEdit;
    });

    if (!isEdit) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Profile Updated"),
        ),
      );
    }
  }

  Widget buildField({
    required String title,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xff0B1B35),
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: controller,
          enabled: isEdit,

          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xffD9DDE3),
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xffD9DDE3),
              ),
            ),

            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xffD9DDE3),
              ),
            ),
          ),

          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xff3D4C63),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    primaryPhoneController.dispose();
    emailController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          TextButton(
            onPressed: toggleEdit,
            child: Text(
              isEdit ? "Save" : "Edit",
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),

        child: Container(
          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: const Color(0xffF5F5F5),
            border: Border.all(
              color: const Color(0xffD9DDE3),
            ),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// IMAGE
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 70,
                      backgroundColor: Colors.grey.shade300,
                      backgroundImage:
                      image != null
                          ? FileImage(image!)
                          : null,

                      child: image == null
                          ? const Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.white,
                      )
                          : null,
                    ),

                    const SizedBox(height: 12),

                    if (isEdit)
                      GestureDetector(
                        onTap: pickImage,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),

                          decoration: BoxDecoration(
                            color: const Color(0xffE5E7EB),
                            borderRadius:
                            BorderRadius.circular(6),
                          ),

                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Text(
                                "Upload Picture",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xff0B1B35),
                                ),
                              ),

                              SizedBox(width: 8),

                              Icon(
                                Icons.add_photo_alternate_outlined,
                                color: Color(0xff0B1B35),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              buildField(
                title: "Full name",
                controller: nameController,
              ),

              const SizedBox(height: 18),

              buildField(
                title: "Email",
                controller: primaryPhoneController,
              ),

              const SizedBox(height: 18),

              buildField(
                title: "National ID",
                controller: emailController,
              ),

              const SizedBox(height: 18),


              buildField(
                title: "Address",
                controller: addressController,
              ),


              const SizedBox(height: 10),


              /// UPDATE BUTTON
              if (isEdit)
                SizedBox(
                  width: double.infinity,
                  height: 52,

                  child: ElevatedButton(
                    onPressed: toggleEdit,

                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xffF9CC2F),
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(8),
                      ),
                    ),

                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: const [
                        Text(
                          "Save",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),

                        SizedBox(width: 8),

                        Icon(
                          Icons.check,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}