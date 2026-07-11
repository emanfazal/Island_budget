import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  String? id;
  String? userId;
  String? type;
  String? title;
  String? body;
  Timestamp? recieveAt;
  bool seen;

  NotificationModel({
    this.id,
    this.userId,
    this.type,
    this.title,
    this.body,
    this.recieveAt,
    this.seen = false,
  });

  /// from json
  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        id: json['id'],
        userId: json['userId'],
        type: json['type'],
        title: json['title'],
        body: json['body'],
        recieveAt: json['receiveAt'],
        seen: json['seen'],
      );

  /// to json
  Map<String, dynamic> toJson() => {
        'userId': userId,
        'type': type,
        'title': title,
        'body': body,
        'receiveAt': recieveAt,
        'seen': seen,
      };

  /// copy with
  NotificationModel copyWith({
    String? id,
    String? userId,
    String? type,
    String? title,
    String? body,
    Timestamp? recieveAt,
    bool? seen,
  }) =>
      NotificationModel(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        type: type ?? this.type,
        title: title ?? this.title,
        body: body ?? this.body,
        recieveAt: recieveAt ?? this.recieveAt,
        seen: seen ?? this.seen,
      );
}
