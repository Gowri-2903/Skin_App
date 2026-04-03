import 'package:flutter/material.dart';
import '../widgets.dart';
import 'admin_users_screen.dart';
import 'admin_predictions_screen.dart';
import 'admin_disease_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  Widget tile(BuildContext context, String title, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => screen));
      },
      child: AppWidgets.card(
        child: Row(
          children: [
            Icon(icon, size: 30),
            const SizedBox(width: 15),
            Text(title,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16)
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppWidgets.appBar(context, "Admin Dashboard"),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            tile(context, "Users", Icons.people,
                const AdminUsersScreen()),
            tile(context, "Predictions", Icons.analytics,
                const AdminPredictionsScreen()),
            tile(context, "Diseases", Icons.medical_services,
                const AdminDiseaseScreen()),
          ],
        ),
      ),
    );
  }
}