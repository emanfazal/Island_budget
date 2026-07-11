class AndroidDeviceModel {
  final String? id;
  final String? deviceId;
  final String? brand;
  final String? model;
  final String? name;
  final String? versionRelease;
  final String? userId;

  AndroidDeviceModel({
    this.id,
    this.deviceId,
    this.brand,
    this.model,
    this.name,
    this.versionRelease,
    this.userId,
  });

  factory AndroidDeviceModel.fromJson(Map<String, dynamic> json) {
    return AndroidDeviceModel(
      id: json['id'],
      deviceId: json['deviceId'],
      brand: json['brand'],
      model: json['model'],
      name: json['name'],
      versionRelease: json['versionRelease'],
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() => {
        'deviceId': deviceId,
        'brand': brand,
        'model': model,
        'name': name,
        'versionRelease': versionRelease,
        'userId': userId
      };

  /// copyWith
  AndroidDeviceModel copyWith({
    String? id,
    String? deviceId,
    String? brand,
    String? model,
    String? name,
    String? versionRelease,
    String? userId,
  }) {
    return AndroidDeviceModel(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      name: name ?? this.name,
      versionRelease: versionRelease ?? this.versionRelease,
      userId: userId ?? this.userId,
    );
  }
}
