import 'dart:io';
import 'package:flutter/material.dart';
import '../colors.dart';

class ResultScreen extends StatefulWidget {
  final Map data;

  const ResultScreen({super.key, required this.data});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  double confidence = 0;

  @override
  void initState() {
    super.initState();

    confidence = (widget.data["Confidence"] ?? 0).toDouble();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = Tween<double>(begin: 0, end: confidence / 100)
        .animate(_controller)
      ..addListener(() => setState(() {}));

    _controller.forward();
  }

  Color severityColor(double c) {
    if (c > 85) return Colors.red;
    if (c > 60) return Colors.orange;
    return AppColors.primary;
  }

  String severityText(double c) {
    if (c > 85) return "Severe";
    if (c > 60) return "Moderate";
    return "Mild";
  }

  Widget buildImage(String? path) {
    if (path == null) return const SizedBox();

    if (path.startsWith("http")) {
      return Image.network(path, fit: BoxFit.cover);
    } else {
      return Image.file(File(path), fit: BoxFit.cover);
    }
  }

  Widget section(IconData icon, String title, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          CircleAvatar(
            backgroundColor: AppColors.primary.withOpacity(0.1),
            child: Icon(icon, color: AppColors.primary),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
                const SizedBox(height: 6),
                Text(text,
                    style: const TextStyle(
                        color: AppColors.textLight)),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Diagnosis Result"),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // 🔥 IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 220,
              width: double.infinity,
              child: buildImage(widget.data["image"]),
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 RESULT CARD (AQUA GRADIENT)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.aquaGradient, // 🔥 HERE
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                )
              ],
            ),
            child: Column(
              children: [

                // Disease Name
                Text(
                  widget.data["Disease"] ?? "Unknown",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 14),

                // Progress Bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: _animation.value,
                    minHeight: 8,
                    backgroundColor: Colors.white30,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                // Confidence
                Text(
                  "Confidence: ${confidence.toStringAsFixed(2)}%",
                  style: const TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 14),

                // Severity Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 6),
                  decoration: BoxDecoration(
                    color: severityColor(confidence),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    severityText(confidence),
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 DETAILS
          section(
            Icons.info,
            "Description",
            widget.data["Description"] ?? "",
          ),

          section(
            Icons.medical_services,
            "Medical Recommendation",
            widget.data["Medical Recommendation"] ?? "",
          ),

          section(
            Icons.spa,
            "Skincare Advice",
            widget.data["Skincare Advice"] ?? "",
          ),
        ],
      ),
    );
  }
}