import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spender/features/add_splits/domain/models/split_participant_model.dart';

class SplitGroupModel {
  final String? id;
  final String? userId;
  final String? groupName;
  final Timestamp? splitDate;
  final double? totalAmount;
  final List<SplitParticipantModel>? participants;

  SplitGroupModel({
    this.id,
    this.userId,
    this.groupName,
    this.splitDate,
    this.totalAmount,
    this.participants,
  });

  /// to json
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'groupName': groupName,
      'userId': userId,
      'splitDate': splitDate,
      'totalAmount': totalAmount,
      'participants':
          participants?.map((participant) => participant.toJson()).toList(),
    };
  }

  /// from json
  factory SplitGroupModel.fromJson(Map<String, dynamic> json) {
    return SplitGroupModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      groupName: json['groupName'] as String,
      splitDate: json['splitDate'] as Timestamp,
      totalAmount: json['totalAmount'] as double,
      participants: (json['participants'] as List<dynamic>)
          .map((participant) => SplitParticipantModel.fromJson(participant))
          .toList(),
    );
  }
}
