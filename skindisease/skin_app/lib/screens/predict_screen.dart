import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';

import '../colors.dart';
import '../services/api_service.dart';
import '../session.dart';
import 'result_screen.dart';

class PredictScreen extends StatefulWidget {
  final File image;

  const PredictScreen({super.key, required this.image});

  @override
  State<PredictScreen> createState() => _PredictScreenState();
}

class _PredictScreenState extends State<PredictScreen>
    with SingleTickerProviderStateMixin {

  double progress = 0.0;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // 🔄 ROTATION ANIMATION
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    simulateProgress();
    runPrediction();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🔄 FAKE PROGRESS (SMOOTH UX)
  void simulateProgress() {
    Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (progress < 0.9) {
        setState(() => progress += 0.05);
      } else {
        timer.cancel();
      }
    });
  }

  // 🔥 API CALL
  void runPrediction() async {
    try {
      final res = await ApiService.predictImage(
        widget.image,
        UserSession.username,
      );

      setState(() => progress = 1.0);

      await Future.delayed(const Duration(milliseconds: 500));

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            data: {
              ...res,
              "image": widget.image.path,
            },
          ),
        ),
      );
    } catch (e) {

      // ❌ ERROR HANDLING
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Prediction failed")),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.aquaGradient,
        ),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // 🔄 ROTATING ICON
              RotationTransition(
                turns: _controller,
                child: const Icon(
                  Icons.health_and_safety,
                  size: 80,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 25),

              // TEXT
              const Text(
                "Analyzing Skin...",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 25),

              // 📊 PROGRESS BAR
              Container(
                width: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white24,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.transparent,
                    valueColor:
                        const AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "${(progress * 100).toInt()}%",
                style: const TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 30),

              // OPTIONAL IMAGE PREVIEW
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.file(
                  widget.image,
                  height: 120,
                  width: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}