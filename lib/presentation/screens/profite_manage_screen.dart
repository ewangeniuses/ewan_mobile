import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math';

class ProfiteManageScreen extends StatefulWidget {
  const ProfiteManageScreen({super.key});

  @override
  State<ProfiteManageScreen> createState() => _ProfiteManageScreenState();
}

class _ProfiteManageScreenState extends State<ProfiteManageScreen> {
  // Dummy summary data
  final double totalIncome = 1250.50;
  final double balance = 820.75;
  final double availableToWithdraw = 500.00;

  // Dummy weekly income data
  final List<double> weeklyIncome = [150, 200, 180, 220, 170, 300, 200];

  // Dummy transactions
  final List<Map<String, dynamic>> transactions = [
    {
      "title": "درس رياضيات - الصف الخامس",
      "date": "2025-09-25",
      "amount": 50.0,
      "type": "income"
    },
    {
      "title": "درس كيمياء - الصف الحادي عشر",
      "date": "2025-09-24",
      "amount": 80.0,
      "type": "income"
    },
    {
      "title": "سحب نقدي",
      "date": "2025-09-23",
      "amount": 200.0,
      "type": "expense"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("الأرباح"),
        foregroundColor: Colors.white,
        backgroundColor: theme.primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Cards
            SizedBox(
              height: 170,
              
              child: ListView(
                
                scrollDirection: Axis.horizontal,
                children: [
                  SizedBox(
                    width: 180,
                    child: AnimatedProfitCard(
                      title: "إجمالي الدخل",
                      icon: Icons.monetization_on,
                      color: Colors.blue,
                      amount: totalIncome,
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 180,
                    child: AnimatedProfitCard(
                      title: "الرصيد المتاح",
                      icon: Icons.account_balance_wallet,
                      color: Colors.green,
                      amount: balance,
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 180,
                    child: AnimatedProfitCard(
                      title: "قابل للسحب",
                      icon: Icons.attach_money,
                      color: Colors.orange,
                      amount: availableToWithdraw,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Weekly income chart
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "الدخل الأسبوعي",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 180,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(show: true),
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: true)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                const days = ["Sat", "Sun", "Mon", "Tue", "Wed", "Thu", "Fri"];
                                int index = value.toInt();
                                if (index >= 0 && index < days.length) {
                                  return Text(days[index], style: const TextStyle(fontSize: 12));
                                }
                                return const Text("");
                              },
                              interval: 1,
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: List.generate(
                              weeklyIncome.length,
                              (index) => FlSpot(index.toDouble(), weeklyIncome[index]),
                            ),
                            isCurved: true,
                            gradient: const LinearGradient(
                              colors: [Colors.blue, Colors.lightBlueAccent],
                            ),
                            barWidth: 4,
                            dotData: FlDotData(show: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Transactions
            const Text(
              "المعاملات الأخيرة",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final tx = transactions[index];
                return TransactionTile(
                  title: tx["title"],
                  date: tx["date"],
                  amount: tx["amount"],
                  type: tx["type"],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Animated Profit Card Widget
class AnimatedProfitCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final double amount;

  const AnimatedProfitCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: amount),
      duration: const Duration(seconds: 1),
      builder: (context, value, _) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.8), color.withOpacity(0.3)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              "QAR ${value.toStringAsFixed(2)}",
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// Transaction Tile Widget
class TransactionTile extends StatelessWidget {
  final String title;
  final String date;
  final double amount;
  final String type; // income or expense

  const TransactionTile({
    super.key,
    required this.title,
    required this.date,
    required this.amount,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final color = type == "income" ? Colors.green : Colors.red;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            child: Icon(
              type == "income" ? Icons.arrow_downward : Icons.arrow_upward,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(date, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Text(
            "${type == "income" ? '+' : '-'} QAR ${amount.toStringAsFixed(2)}",
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}
