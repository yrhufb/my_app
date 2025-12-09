import 'package:flutter/material.dart';
import 'today_overview_page.dart';
import 'expenses_drawer_page.dart';
import 'add_expense_page.dart';
import 'bottom_nav_main.dart';
import 'categories_page.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  Widget _buildTile(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Widget page,
      }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: ListTile(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Icon(icon, size: 30, color: Colors.green),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_back_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8efff),
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('القائمة الرئيسية - My Wallet'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          _buildTile(
            context,
            title: 'مصاريف اليوم',
            subtitle: 'ملخص اليوم حسب ما أدخله المستخدم',
            icon: Icons.today,
            page: const TodayOverviewPage(),
          ),
          _buildTile(
            context,
            title: 'سجل المصاريف',
            subtitle: 'قائمة بالمصاريف مع Drawer جانبي',
            icon: Icons.list_alt,
            page: const ExpensesDrawerPage(),
          ),
          _buildTile(
            context,
            title: 'أنواع المصاريف',
            subtitle: 'عرض المصاريف بحسب كل فئة وتفاصيلها',
            icon: Icons.category,
            page: const CategoriesPage(),
          ),
          _buildTile(
            context,
            title: 'إضافة مصروف جديد',
            subtitle: 'نموذج إدخال + اختيار فئة + حفظ في السجل',
            icon: Icons.add,
            page: const AddExpensePage(),
          ),
          _buildTile(
            context,
            title: 'ملخص الشهر والإحصائيات',
            subtitle: 'اختيار شهر وحساب الإجمالي والإحصائيات',
            icon: Icons.bar_chart,
            page: const BottomNavMain(),
          ),
        ],
      ),
    );
  }
}