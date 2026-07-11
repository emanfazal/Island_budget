import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spender/util/enums/app_enums.dart';

class TransactionModel {
  String? id;
  String? userId;
  TransactionTypeEnum? transactionType;
  String? accountId;
  double? amount;
  CategoryEnum? category;
  String? note;
  Timestamp? date;
  Timestamp? createdAt;
  ReoccurOption? reoccurOption;

  TransactionModel({
    this.id,
    this.userId,
    this.transactionType,
    this.accountId,
    this.amount,
    this.category,
    this.note,
    this.date,
    // this.reminder,
    this.createdAt,
    this.reoccurOption = ReoccurOption.none,
  });

  // ----------------------------
  //       FROM JSON
  // ----------------------------
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      userId: json['userId'],
      transactionType: TransactionTypeEnum.fromString(json['transactionType']),
      accountId: json['accountId'],
      amount: (json['amount'] is int)
          ? (json['amount'] as int).toDouble()
          : json['amount'],
      category: CategoryEnum.fromString((json['category'] as String)),
      note: json['note'],
      date: json['date'] is Timestamp ? json['date'] : null,
      // reminder: json['reminder'] is Timestamp ? json['reminder'] : null,
      createdAt: json['createdAt'] is Timestamp ? json['createdAt'] : null,
      reoccurOption: ReoccurOption.fromString(json['reoccurOption']),
    );
  }

  // ----------------------------
  //         TO JSON
  // ----------------------------
  Map<String, dynamic> toJson() {
    Timestamp? nextDate;
    switch (reoccurOption) {
      case ReoccurOption.weekly:
        nextDate = Timestamp.fromDate(DateTime(
            date!.toDate().year, date!.toDate().month, date!.toDate().day + 7));
        break;
      case ReoccurOption.biweekly:
        nextDate = Timestamp.fromDate(DateTime(date!.toDate().year,
            date!.toDate().month, date!.toDate().day + 14));
        break;
      case ReoccurOption.monthly:
        nextDate = Timestamp.fromDate(DateTime(
            date!.toDate().year, date!.toDate().month + 1, date!.toDate().day));
        break;

      default:
        nextDate = null;
    }
    return {
      'userId': userId,
      'transactionType': transactionType?.title(),
      'accountId': accountId,
      'amount': amount,
      "category": category?.name ?? "",
      'note': note,
      'date': date,
      'createdAt': createdAt,
      'nextDate': nextDate,
      'reoccurOption': reoccurOption?.title(),
    };
  }

  // ----------------------------
  //         COPY WITH
  // ----------------------------
  TransactionModel copyWith({
    String? id,
    String? userId,
    TransactionTypeEnum? transactionType,
    String? accountId,
    double? amount,
    CategoryEnum? category,
    String? note,
    Timestamp? date,
    Timestamp? reminder,
    Timestamp? createdAt,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      transactionType: transactionType ?? this.transactionType,
      accountId: accountId ?? this.accountId,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      note: note ?? this.note,
      date: date ?? this.date,
      // reminder: reminder ?? this.reminder,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
