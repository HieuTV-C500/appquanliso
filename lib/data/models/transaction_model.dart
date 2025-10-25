import 'package:uuid/uuid.dart';

enum TransactionType {
  income,
  expense,
}

enum TransactionCategory {
  // Income categories
  salary,
  business,
  investment,
  gift,
  other_income,
  
  // Expense categories
  food,
  transport,
  shopping,
  entertainment,
  bills,
  healthcare,
  education,
  housing,
  other_expense,
}

class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final TransactionCategory category;
  final DateTime date;
  final String? description;

  TransactionModel({
    String? id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.description,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'type': type.index,
      'category': category.index,
      'date': date.millisecondsSinceEpoch,
      'description': description,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      title: map['title'],
      amount: map['amount'].toDouble(),
      type: TransactionType.values[map['type']],
      category: TransactionCategory.values[map['category']],
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
      description: map['description'],
    );
  }

  TransactionModel copyWith({
    String? id,
    String? title,
    double? amount,
    TransactionType? type,
    TransactionCategory? category,
    DateTime? date,
    String? description,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      date: date ?? this.date,
      description: description ?? this.description,
    );
  }
}

extension TransactionCategoryExtension on TransactionCategory {
  String get displayName {
    switch (this) {
      case TransactionCategory.salary:
        return 'Lương';
      case TransactionCategory.business:
        return 'Kinh doanh';
      case TransactionCategory.investment:
        return 'Đầu tư';
      case TransactionCategory.gift:
        return 'Quà tặng';
      case TransactionCategory.other_income:
        return 'Thu nhập khác';
      case TransactionCategory.food:
        return 'Ăn uống';
      case TransactionCategory.transport:
        return 'Di chuyển';
      case TransactionCategory.shopping:
        return 'Mua sắm';
      case TransactionCategory.entertainment:
        return 'Giải trí';
      case TransactionCategory.bills:
        return 'Hóa đơn';
      case TransactionCategory.healthcare:
        return 'Y tế';
      case TransactionCategory.education:
        return 'Giáo dục';
      case TransactionCategory.housing:
        return 'Nhà ở';
      case TransactionCategory.other_expense:
        return 'Chi tiêu khác';
    }
  }

  String get icon {
    switch (this) {
      case TransactionCategory.salary:
        return '💰';
      case TransactionCategory.business:
        return '💼';
      case TransactionCategory.investment:
        return '📈';
      case TransactionCategory.gift:
        return '🎁';
      case TransactionCategory.other_income:
        return '💵';
      case TransactionCategory.food:
        return '🍔';
      case TransactionCategory.transport:
        return '🚗';
      case TransactionCategory.shopping:
        return '🛍️';
      case TransactionCategory.entertainment:
        return '🎮';
      case TransactionCategory.bills:
        return '📄';
      case TransactionCategory.healthcare:
        return '🏥';
      case TransactionCategory.education:
        return '📚';
      case TransactionCategory.housing:
        return '🏠';
      case TransactionCategory.other_expense:
        return '💸';
    }
  }

  bool get isIncome {
    return [
      TransactionCategory.salary,
      TransactionCategory.business,
      TransactionCategory.investment,
      TransactionCategory.gift,
      TransactionCategory.other_income,
    ].contains(this);
  }
}