import 'package:cloud_firestore/cloud_firestore.dart';

class ContributionModel {
  String? id;
  String? userId;
  String? goalId;
  double? amount;
  String? note;
  String? accountId;
  Timestamp? date;
  Timestamp? createdAt;

  ContributionModel({
    this.id,
    this.userId,
    this.goalId,
    this.amount,
    this.note,
    this.accountId,
    this.date,
    this.createdAt,
  });

  /// to json
  Map<String, dynamic> toJson() => {
        'userId': userId,
        'goalId': goalId,
        'amount': amount,
        'note': note,
        'accountId': accountId,
        'date': date,
        'createdAt': createdAt,
      };

  /// from json
  ContributionModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    goalId = json['goalId'];
    amount = json['amount'];
    note = json['note'];
    accountId = json['accountId'];
    date = json['date'];
    createdAt = json['createdAt'];
  }

  /// copy with
  ContributionModel copyWith({
    String? id,
    String? userId,
    String? goalId,
    double? amount,
    String? note,
    String? accountId,
    Timestamp? date,
    Timestamp? createdAt,
  }) {
    return ContributionModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      goalId: goalId ?? this.goalId,
      amount: amount ?? this.amount,
      note: note ?? this.note,
      accountId: accountId ?? this.accountId,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
