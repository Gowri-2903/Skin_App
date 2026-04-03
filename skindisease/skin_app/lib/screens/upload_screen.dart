import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../colors.dart';
import '../widgets.dart'; // ✅ IMPORTANT (you missed this)
import 'predict_screen.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  File? image;

  Future pickImage(ImageSource source) async {
    final picked = await ImagePicker().pickImage(source: source);
    if (picked != null) setState(() => image = File(picked.path));
  }

  void goToPredict() {
    if (image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select an image")),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PredictScreen(image: image!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppWidgets.appBar(context, "Upload Image"),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 10),

            // 🔥 TITLE
            const Text(
              "Upload Skin Image",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "Take a photo or choose from gallery",
              style: TextStyle(color: AppColors.textLight),
            ),

            const SizedBox(height: 20),

            // 🔥 IMAGE PREVIEW CARD
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: image != null
                    ? Image.file(image!, fit: BoxFit.cover)
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.image,
                              size: 60, color: AppColors.textLight),
                          SizedBox(height: 10),
                          Text(
                            "No image selected",
                            style: TextStyle(
                                color: AppColors.textLight),
                          )
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 25),

            // 🔘 BUTTONS
            Row(
              children: [
                Expanded(
                  child: AppWidgets.button(
                    text: "Gallery",
                    icon: Icons.photo,
                    onPressed: () => pickImage(ImageSource.gallery),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppWidgets.button(
                    text: "Camera",
                    icon: Icons.camera_alt,
                    onPressed: () => pickImage(ImageSource.camera),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // 🔥 CONTINUE BUTTON
            AppWidgets.button(
              text: "Continue to Prediction",
              icon: Icons.arrow_forward,
              onPressed: goToPredict,
            ),
          ],
        ),
      ),
    );
  }
}