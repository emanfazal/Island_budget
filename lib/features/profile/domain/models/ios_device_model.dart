class IosDeviceModel {
  final String? id;
  final String? name;
  final String? model;
  final String? systemName;
  final String? systemVersion;
  final String? deviceId;
  final String? userId;

  IosDeviceModel({
    this.id,
    this.name,
    this.model,
    this.systemName,
    this.systemVersion,
    this.deviceId,
    this.userId,
  });

  /// from json
  factory IosDeviceModel.fromJson(Map<String, dynamic> json) => IosDeviceModel(
        id: json['id'],
        name: json['name'],
        model: json['model'],
        systemName: json['systemName'],
        systemVersion: json['systemVersion'],
        deviceId: json['deviceId'],
        userId: json['userId'],
      );

  /// to json
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'model': model,
        'systemName': systemName,
        'systemVersion': systemVersion,
        'deviceId': deviceId,
        'userId': userId
      };

  IosDeviceModel copyWith({
    String? id,
    String? name,
    String? model,
    String? systemName,
    String? systemVersion,
    String? deviceId,
    String? userId,
  }) =>
      IosDeviceModel(
        id: id ?? this.id,
        name: name ?? this.name,
        model: model ?? this.model,
        systemName: systemName ?? this.systemName,
        systemVersion: systemVersion ?? this.systemVersion,
        deviceId: deviceId ?? this.deviceId,
        userId: userId ?? this.userId,
      );
}
