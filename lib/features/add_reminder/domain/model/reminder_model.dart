import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spender/util/enums/app_enums.dart';

class ReminderModel {
  String? id;
  String? userId;
  TransactionTypeEnum? transactionType;
  String? transactionId;
  double? amount;
  CategoryEnum? category;
  String? nameOfReminder;
  Timestamp? date;
  Timestamp? createdAt;

  ReminderModel({
    this.id,
    this.userId,
    this.transactionType,
    this.transactionId,
    this.amount,
    this.category,
    this.nameOfReminder,
    this.date,
    this.createdAt,
  });

  // ----------------------------
  //       FROM JSON
  // ----------------------------
  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      id: json['id'],
      userId: json['userId'],
      transactionType: TransactionTypeEnum.fromString(json['transactionType']),
      transactionId: json['transactionId'],
      amount: (json['amount'] is int)
          ? (json['amount'] as int).toDouble()
          : json['amount'],
      category:
          CategoryEnum.fromString((json['category'] as String).toLowerCase()),
      nameOfReminder: json['nameOfReminder'],
      date: json['date'] is Timestamp ? json['date'] : null,
      createdAt: json['createdAt'] is Timestamp ? json['createdAt'] : null,
    );
  }

  // ----------------------------
  //         TO JSON
  // ----------------------------
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'transactionType': transactionType?.title(),
      'transactionId': transactionId,
      'amount': amount,
      "category": category?.title().toLowerCase() ?? "",
      'nameOfReminder': nameOfReminder,
      'date': date,
      'createdAt': createdAt,
    };
  }

  // ----------------------------
  //         COPY WITH
  // ----------------------------
  ReminderModel copyWith({
    String? id,
    String? userId,
    TransactionTypeEnum? transactionType,
    String? transactionId,
    double? amount,
    CategoryEnum? category,
    String? nameOfReminder,
    Timestamp? date,
    Timestamp? createdAt,
  }) {
    return ReminderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      transactionType: transactionType ?? this.transactionType,
      transactionId: transactionId ?? this.transactionId,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      nameOfReminder: nameOfReminder ?? this.nameOfReminder,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
