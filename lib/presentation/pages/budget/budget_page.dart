import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:finance_manager/data/models/transaction_model.dart';
import 'package:finance_manager/data/services/database_service.dart';

class BudgetPage extends StatefulWidget {
  const BudgetPage({super.key});

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  Map<TransactionCategory, double> budgetLimits = {};
  Map<TransactionCategory, double> currentSpending = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBudgetData();
  }

  Future<void> _loadBudgetData() async {
    setState(() {
      isLoading = true;
    });

    try {
      // In a real app, you would load budget limits from SharedPreferences or a database
      // For now, we'll use some default values
      final defaultBudgets = {
        TransactionCategory.food: 2000000.0,
        TransactionCategory.transport: 1000000.0,
        TransactionCategory.shopping: 1500000.0,
        TransactionCategory.entertainment: 800000.0,
        TransactionCategory.bills: 3000000.0,
        TransactionCategory.healthcare: 1000000.0,
        TransactionCategory.education: 2000000.0,
        TransactionCategory.housing: 5000000.0,
      };

      final totals = await DatabaseService.getTotalsByCategory();
      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month, 1);
      final endOfMonth = DateTime(now.year, now.month + 1, 0);
      
      final monthTransactions = await DatabaseService.getTransactionsByDateRange(
        startOfMonth,
        endOfMonth,
      );

      final monthSpending = <TransactionCategory, double>{};
      for (final transaction in monthTransactions) {
        if (transaction.type == TransactionType.expense) {
          monthSpending[transaction.category] = 
              (monthSpending[transaction.category] ?? 0) + transaction.amount;
        }
      }

      setState(() {
        budgetLimits = defaultBudgets;
        currentSpending = monthSpending;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ngân sách'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _showBudgetEditDialog,
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadBudgetData,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMonthlyOverview(),
                    const SizedBox(height: 24),
                    _buildBudgetCategories(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildMonthlyOverview() {
    final totalBudget = budgetLimits.values.fold(0.0, (sum, limit) => sum + limit);
    final totalSpent = currentSpending.values.fold(0.0, (sum, spent) => sum + spent);
    final remaining = totalBudget - totalSpent;
    final percentage = totalBudget > 0 ? (totalSpent / totalBudget) * 100 : 0;

    final currencyFormat = NumberFormat.currency(
      locale: 'vi_VN',
      symbol: '₫',
      decimalDigits: 0,
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tổng quan tháng ${DateTime.now().month}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildOverviewItem(
                  'Ngân sách',
                  currencyFormat.format(totalBudget),
                  Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildOverviewItem(
                  'Đã chi',
                  currencyFormat.format(totalSpent),
                  Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildOverviewItem(
                  'Còn lại',
                  currencyFormat.format(remaining),
                  remaining >= 0 ? Colors.green.shade300 : Colors.red.shade300,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildOverviewItem(
                  'Tỷ lệ',
                  '${percentage.toStringAsFixed(1)}%',
                  Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: Colors.white.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(
              percentage > 90 ? Colors.red : Colors.green,
            ),
            minHeight: 8,
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewItem(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: color.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildBudgetCategories() {
    final expenseCategories = TransactionCategory.values.where((c) => !c.isIncome);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ngân sách theo danh mục',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...expenseCategories.map((category) {
          final budget = budgetLimits[category] ?? 0;
          final spent = currentSpending[category] ?? 0;
          final remaining = budget - spent;
          final percentage = budget > 0 ? (spent / budget) * 100 : 0;

          return _buildBudgetCategoryCard(
            category,
            budget,
            spent,
            remaining,
            percentage,
          );
        }),
      ],
    );
  }

  Widget _buildBudgetCategoryCard(
    TransactionCategory category,
    double budget,
    double spent,
    double remaining,
    double percentage,
  ) {
    final currencyFormat = NumberFormat.currency(
      locale: 'vi_VN',
      symbol: '₫',
      decimalDigits: 0,
    );

    Color progressColor = Colors.green;
    if (percentage >= 90) {
      progressColor = Colors.red;
    } else if (percentage >= 75) {
      progressColor = Colors.orange;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  category.icon,
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.displayName,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${currencyFormat.format(spent)} / ${currencyFormat.format(budget)}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${percentage.toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: progressColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      remaining >= 0 ? 'Còn ${currencyFormat.format(remaining)}' : 'Vượt ${currencyFormat.format(remaining.abs())}',
                      style: TextStyle(
                        color: remaining >= 0 ? Colors.green : Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: Colors.grey.withOpacity(0.3),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              minHeight: 6,
            ),
          ],
        ),
      ),
    );
  }

  void _showBudgetEditDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chỉnh sửa ngân sách'),
        content: const Text('Tính năng chỉnh sửa ngân sách sẽ được triển khai trong phiên bản tương lai.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }
}