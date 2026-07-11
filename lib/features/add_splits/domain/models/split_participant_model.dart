class SplitParticipantModel {
  int? id;
  String? name;
  double? paid;
  double? owes;
  SplitParticipantModel({this.id, this.name, this.paid = 0, this.owes = 0});

  /// to json and from json
  Map<String, dynamic> toJson() =>
      {"id": id, 'name': name, 'paid': paid, 'owes': owes};
  factory SplitParticipantModel.fromJson(Map<String, dynamic> json) {
    return SplitParticipantModel(
      id: json['id'],
      name: json['name'],
      paid: json['paid'],
      owes: json['owes'],
    );
  }

  /// copy with
  SplitParticipantModel copyWith({
    int? id,
    String? name,
    double? paid,
    double? owes,
  }) {
    return SplitParticipantModel(
      id: id ?? this.id,
      name: name ?? this.name,
      paid: paid ?? this.paid,
      owes: owes ?? this.owes,
    );
  }
}
