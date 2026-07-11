import 'package:firebase_auth/firebase_auth.dart';

class NotificationSettingModel {
  String? id;
  String? userId;
  bool newOffer;
  bool news;
  bool promotion;
  bool community;
  bool email;
  bool whatsapp;

  NotificationSettingModel({
    this.id,
    this.userId,
    this.newOffer = true,
    this.news = true,
    this.promotion = true,
    this.community = true,
    this.email = true,
    this.whatsapp = true,
  });

  /// to json
  Map<String, dynamic> toJson() => {
        'userId': userId ?? FirebaseAuth.instance.currentUser!.uid,
        'newOffer': newOffer,
        'news': news,
        'promotion': promotion,
        'community': community,
        'email': email,
        'whatsapp': whatsapp,
      };

  /// from json
  factory NotificationSettingModel.fromJson(Map<String, dynamic> json) =>
      NotificationSettingModel(
        id: json['id'],
        userId: json['userId'],
        newOffer: json['newOffer'],
        news: json['news'],
        promotion: json['promotion'],
        community: json['community'],
        email: json['email'],
        whatsapp: json['whatsapp'],
      );

  /// copy with
  NotificationSettingModel copyWith({
    String? id,
    String? userId,
    bool? newOffer,
    bool? news,
    bool? promotion,
    bool? community,
    bool? email,
    bool? whatsapp,
  }) =>
      NotificationSettingModel(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        newOffer: newOffer ?? this.newOffer,
        news: news ?? this.news,
        promotion: promotion ?? this.promotion,
        community: community ?? this.community,
        email: email ?? this.email,
        whatsapp: whatsapp ?? this.whatsapp,
      );
}
