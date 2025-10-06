import 'package:flutter/material.dart';

class TeacherDashboardCardWidget extends StatelessWidget {
  final double todayEarnings;
  final double monthEarnings;
  final double totalEarnings;
  final int totalLessons;
  final int ongoingLessons;
  final String currency;

  const TeacherDashboardCardWidget({
    super.key,
    required this.todayEarnings,
    required this.monthEarnings,
    required this.totalEarnings,
    required this.totalLessons,
    required this.ongoingLessons,
    this.currency = "ريال",
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.primaryColor,
            theme.primaryColor.withOpacity(0.85),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.primaryColor.withOpacity(0.4),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "📊 لوحة المعلم",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),

          // Earnings row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildItem("اليوم", "$todayEarnings $currency"),
              _buildItem("هذا الشهر", "$monthEarnings $currency"),
              _buildItem("الإجمالي", "$totalEarnings $currency"),
            ],
          ),

          const SizedBox(height: 20),
          const Divider(color: Colors.white54),

          // Lessons row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem(Icons.menu_book, "الدروس الكلية", totalLessons.toString()),
              _buildStatItem(Icons.play_circle_fill, "الدروس الجارية", ongoingLessons.toString()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
