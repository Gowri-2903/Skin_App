import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../colors.dart';
import '../widgets.dart';
import 'result_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List history = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    var res = await ApiService.getHistory();
    setState(() {
      history = res;
      loading = false;
    });
  }

  Widget historyCard(Map h) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(
              data: {
                "Disease": h["disease"] ?? "",
                "Confidence": h["confidence"] ?? 0,
                "Description": h["description"] ?? "",
                "Medical Recommendation": h["recommendation"] ?? "",
                "Skincare Advice": h["skincare"] ?? "",
                "image": h["image"] ?? "",
              },
            ),
          ),
        );
      },
      child: AppWidgets.card(
        child: Row(
          children: [

            // 🖼️ IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                h["image"] ?? "",
                height: 70,
                width: 70,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image, size: 50),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    h["disease"] ?? "Unknown",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Confidence: ${(h["confidence"] ?? 0).toStringAsFixed(2)}%",
                    style: const TextStyle(
                        color: AppColors.textLight),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppWidgets.appBar(context, "History"),

      body: loading
          ? AppWidgets.loader()
          : history.isEmpty
              ? const Center(child: Text("No history found"))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: history.length,
                  itemBuilder: (_, i) => historyCard(history[i]),
                ),
    );
  }
}