import 'package:flutter/material.dart';
import '../expense_data.dart';

class TodayOverviewPage extends StatelessWidget {
  const TodayOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final todayExpenses = allExpenses.where((e) =>
    e.date.year == now.year &&
        e.date.month == now.month &&
        e.date.day == now.day).toList();

    double total = 0;
    for (var e in todayExpenses) {
      total += e.amount;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('مصاريف اليوم'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'مرحباً 👋',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'إجمالي مصاريف اليوم: ${total.toStringAsFixed(0)} ريال يمني',
              style: const TextStyle(fontSize: 18, color: Colors.green),
            ),
            const SizedBox(height: 16),
            if (todayExpenses.isEmpty)
              const Text('لا توجد مصاريف مسجلة لليوم حتى الآن.')
            else
              ...todayExpenses.map(
                    (exp) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.shade100),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.money),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text('${exp.title} (${exp.category})'),
                      ),
                      Text('${exp.amount.toStringAsFixed(0)} ر.ي'),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 24),
            const Text(
              'نصيحة اليوم:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'كلما سجّلت مصاريفك أولاً بأول، صار من السهل تعرف أين يذهب دخلك كل يوم.',
            ),
          ],
        ),
      ),
    );
  }
}