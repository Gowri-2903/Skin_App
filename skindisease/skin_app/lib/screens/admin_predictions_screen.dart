import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../colors.dart';
import '../widgets.dart';

class AdminPredictionsScreen extends StatefulWidget {
  const AdminPredictionsScreen({super.key});

  @override
  State<AdminPredictionsScreen> createState() =>
      _AdminPredictionsScreenState();
}

class _AdminPredictionsScreenState
    extends State<AdminPredictionsScreen> {

  List data = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    var res = await ApiService.getAdminHistory();
    setState(() {
      data = res;
      loading = false;
    });
  }

  Widget card(Map h) {
    return AppWidgets.card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 👤 USER
          Text(h["username"] ?? "",
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),

          const SizedBox(height: 6),

          // 🦠 DISEASE
          Text("Disease: ${h["disease_name"] ?? ""}"),

          const SizedBox(height: 4),

          // 📊 CONFIDENCE
          Text(
            "Confidence: ${(h["confidence"] ?? 0).toStringAsFixed(2)}%",
            style: const TextStyle(color: AppColors.textLight),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppWidgets.appBar(context, "Predictions"),

      body: loading
          ? AppWidgets.loader()
          : data.isEmpty
              ? const Center(child: Text("No data"))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: data.length,
                  itemBuilder: (_, i) => card(data[i]),
                ),
    );
  }
}