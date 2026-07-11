import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:spender/util/enums/app_enums.dart';

class GoalModel {
  final String? userId;
  final String? id;
  final String? name;
  final GoalTypeEnum? type;
  final double? targetAmount;
  final double? currentAmount;
  final double? initialAmount;
  final Timestamp? startDate;
  final Timestamp? targetDate;
  final Color? color;
  final String? icon;
  final GoalStatusEnum? status;
  final Timestamp? createdAt;
  final Timestamp? updatedAt;

  GoalModel({
    this.id,
    this.userId,
    this.name,
    this.targetAmount,
    this.type,
    this.currentAmount = 0,
    this.initialAmount,
    this.startDate,
    this.targetDate,
    this.color = Colors.blue,
    this.icon = '🎯',
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  /// to json
  Map<String, dynamic> toJson() => {
        "name": name,
        "userId": userId,
        "type": type?.name,
        "targetAmount": targetAmount,
        "currentAmount": currentAmount,
        "initialAmount": initialAmount,
        "startDate": startDate,
        "targetDate": targetDate,
        // ignore: deprecated_member_use
        "color": color?.value,
        "icon": icon,
        "status": status?.name,
        "updatedAt": updatedAt,
      };

  /// from json
  factory GoalModel.fromJson(Map<String, dynamic> json) => GoalModel(
        id: json['id'],
        name: json['name'],
        userId: json['userId'],
        type: GoalTypeEnum.fromString(json['type']),
        targetAmount: json['targetAmount'],
        currentAmount: json['currentAmount'],
        initialAmount: json['initialAmount'],
        startDate: json['startDate'],
        targetDate: json['targetDate'],
        color: Color(json['color']),
        icon: json['icon'],
        status: GoalStatusEnum.fromString(json['status']),
        createdAt: json['createdAt'],
        updatedAt: json['updatedAt'],
      );

  GoalModel copyWith({
    String? name,
    GoalTypeEnum? type,
    String? id,
    Timestamp? createdAt,
    Timestamp? updatedAt,
    String? userId,
    double? targetAmount,
    double? currentAmount,
    double? initialAmount,
    Timestamp? startDate,
    Timestamp? targetDate,
    Color? color,
    String? icon,
    GoalStatusEnum? status,
  }) {
    return GoalModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      type: type ?? this.type,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      initialAmount: initialAmount ?? this.initialAmount,
      startDate: startDate ?? this.startDate,
      targetDate: targetDate ?? this.targetDate,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
