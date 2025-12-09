import 'package:flutter/material.dart';
import '../expense_data.dart';

class BottomNavMain extends StatefulWidget {
  final int initialIndex;

  const BottomNavMain({super.key, this.initialIndex = 0});

  @override
  State<BottomNavMain> createState() => _BottomNavMainState();
}

class _BottomNavMainState extends State<BottomNavMain> {
  late int _currentIndex;

  int _selectedMonth = DateTime.now().month;
  int _selectedYear = DateTime.now().year;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  List<Expense> get _monthlyExpenses {
    return allExpenses.where((e) =>
    e.date.month == _selectedMonth && e.date.year == _selectedYear).toList();
  }

  Widget _buildMonthSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        DropdownButton<int>(
          value: _selectedMonth,
          items: List.generate(
            12,
                (i) => DropdownMenuItem(
              value: i + 1,
              child: Text('شهر ${i + 1}'),
            ),
          ),
          onChanged: (value) {
            if (value == null) return;
            setState(() {
              _selectedMonth = value;
            });
          },
        ),
        const SizedBox(width: 16),
        DropdownButton<int>(
          value: _selectedYear,
          items: List.generate(
            3,
                (i) {
              final year = DateTime.now().year - i;
              return DropdownMenuItem(
                value: year,
                child: Text(year.toString()),
              );
            },
          ),
          onChanged: (value) {
            if (value == null) return;
            setState(() {
              _selectedYear = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildMonthlySummary() {
    final expenses = _monthlyExpenses;
    final total = expenses.fold<double>(
        0, (previousValue, e) => previousValue + e.amount);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMonthSelector(),
          const SizedBox(height: 16),
          Text(
            'إجمالي مصاريف الشهر: ${total.toStringAsFixed(0)} ريال يمني',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('عدد العمليات: ${expenses.length}'),
        ],
      ),
    );
  }

  Widget _buildStatsPage() {
    final expenses = _monthlyExpenses;
    if (expenses.isEmpty) {
      return const Center(child: Text('لا توجد بيانات لهذا الشهر'));
    }

    final total = expenses.fold<double>(
        0, (previousValue, e) => previousValue + e.amount);
    final average = total / expenses.length;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMonthSelector(),
          const SizedBox(height: 16),
          Text(
            'إجمالي المصاريف: ${total.toStringAsFixed(0)} ريال يمني',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('عدد العمليات: ${expenses.length}'),
          const SizedBox(height: 8),
          Text(
            'متوسط المصروف في العملية الواحدة: ${average.toStringAsFixed(0)} ريال يمني',
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildMonthlySummary(), // index 0
      _buildStatsPage(),      // index 1
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ملخص الشهر والإحصائيات'),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() {
            _currentIndex = i;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'الملخص',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'إحصائيات',
          ),
        ],
      ),
    );
  }
}