import 'package:flutter/material.dart';
import '../expense_data.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  String _formatDate(DateTime d) {
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      'طعام وشراب',
      'مواصلات',
      'فواتير',
      'تسوق',
      'ترفيه',
      'ادخار',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('أنواع المصاريف'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final catName = categories[index];

          final catExpenses =
          allExpenses.where((e) => e.category == catName).toList();

          final totalForCategory = catExpenses.fold<double>(
            0,
                (sum, e) => sum + e.amount,
          );

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ExpansionTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(catName),
              subtitle: Text(
                'إجمالي هذه الفئة: ${totalForCategory.toStringAsFixed(0)} ريال يمني'
                    '  • عدد العمليات: ${catExpenses.length}',
              ),
              children: [
                if (catExpenses.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('لا توجد عمليات مسجلة لهذه الفئة حتى الآن.'),
                  )
                else
                  ...catExpenses.map(
                        (exp) => ListTile(
                      leading: const Icon(Icons.attach_money),
                      title: Text(exp.title),
                      subtitle: Text(
                        'التاريخ: ${_formatDate(exp.date)}\n'
                            'المبلغ: ${exp.amount.toStringAsFixed(0)} ريال يمني',
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}