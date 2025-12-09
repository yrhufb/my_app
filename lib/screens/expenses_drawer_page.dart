import 'package:flutter/material.dart';
import '../expense_data.dart';
import 'home_menu.dart';
import 'bottom_nav_main.dart';

class ExpensesDrawerPage extends StatelessWidget {
  const ExpensesDrawerPage({super.key});

  String _formatDate(DateTime d) {
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final List<Expense> expenses = List.from(allExpenses.reversed);

    return Scaffold(
      appBar: AppBar(
        title: const Text('سجل المصاريف'),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              child: Center(
                child: Text(
                  'القائمة الجانبية',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('الرئيسية'),
              onTap: () {
                Navigator.pop(context); // اغلاق الـDrawer
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HomeMenu(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: const Text('إحصائيات'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BottomNavMain(
                      initialIndex: 1, // يفتح تبويب الإحصائيات
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: expenses.isEmpty
          ? const Center(child: Text('لا توجد مصاريف مسجلة بعد'))
          : ListView.builder(
        itemCount: expenses.length,
        itemBuilder: (context, index) {
          final e = expenses[index];
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.attach_money),
              title: Text(e.title),
              subtitle: Text(
                'التاريخ: ${_formatDate(e.date)}\n'
                    'الفئة: ${e.category}\n'
                    'المبلغ: ${e.amount.toStringAsFixed(0)} ريال يمني',
              ),
            ),
          );
        },
      ),
    );
  }
}