import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spender/util/enums/app_enums.dart';

class UserModel {
  String? id;
  String? name;
  String? email;
  String? phoneNumber;
  String? dialCode;
  String? countryCode;
  String? gender;
  String? imageUrl;
  String? location;
  String? dateOfBirth;
  Timestamp? createdAt;
  bool? isTwoFactorEnabled;
  bool? isBioMetricEnbled;
  SigninTypeEnum? signinType;
  String? token;
  int? streak;
  Timestamp? lastStreakUpdate;
  List<String>? devices;
  bool? isDeleted; // New field for account deletion status

  UserModel({
    this.id,
    this.name,
    this.email,
    this.phoneNumber,
    this.dialCode,
    this.gender,
    this.imageUrl,
    this.location,
    this.dateOfBirth,
    this.createdAt,
    this.countryCode,
    this.isTwoFactorEnabled = false,
    this.isBioMetricEnbled = false,
    this.signinType = SigninTypeEnum.email,
    this.token,
    this.streak = 0,
    this.lastStreakUpdate,
    this.devices = const [],
    this.isDeleted = false, // Default to false (not deleted)
  });

  /// Convert model to JSON (for Firebase or local storage)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'dialCode': dialCode,
      'gender': gender,
      'imageUrl': imageUrl,
      'location': location,
      'dateOfBirth': dateOfBirth,
      'createdAt': createdAt,
      'countryCode': countryCode,
      'isTwoFactorEnabled': isTwoFactorEnabled,
      'isBioMetricEnbled': isBioMetricEnbled,
      'signinType': signinType?.name,
      'token': token,
      'streak': streak,
      'lastStreakUpdate': lastStreakUpdate,
      'devices': devices,
      'is_deleted': isDeleted,  // Add the is_deleted field in the JSON output
    };
  }

  /// Create model from Firestore map
  factory UserModel.fromJson(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      phoneNumber: map['phoneNumber'],
      dialCode: map['dialCode'],
      gender: map['gender'],
      imageUrl: map['imageUrl'],
      countryCode: map['countryCode'],
      location: map['location'],
      dateOfBirth: map['dateOfBirth'],
      isTwoFactorEnabled: map['isTwoFactorEnabled'],
      isBioMetricEnbled: map['isBioMetricEnbled'],
      token: map['token'],
      streak: map['streak'],
      lastStreakUpdate: map['lastStreakUpdate'],
      devices: map['devices'] != null ? List<String>.from(map['devices']) : null,
      createdAt: map['createdAt'] is Timestamp
          ? map['createdAt']
          : (map['createdAt'] != null
          ? Timestamp.fromDate(DateTime.parse(map['createdAt']))
          : null),
      signinType: map['signinType'] != null
          ? SigninTypeEnum.fromString(map['signinType'])
          : null,
      isDeleted: map['is_deleted'] ?? false,  // Check for 'is_deleted' in Firestore
    );
  }

  /// Create a copy with updated values
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? dialCode,
    String? gender,
    String? imageUrl,
    String? location,
    String? dateOfBirth,
    Timestamp? createdAt,
    String? countryCode,
    bool? isTwoFactorEnabled,
    bool? isBioMetricEnbled,
    SigninTypeEnum? signinType,
    String? token,
    int? streak,
    Timestamp? lastStreakUpdate,
    List<String>? devices,
    bool? isDeleted, // Add isDeleted parameter for copyWith
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      dialCode: dialCode ?? this.dialCode,
      gender: gender ?? this.gender,
      imageUrl: imageUrl ?? this.imageUrl,
      location: location ?? this.location,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      createdAt: createdAt ?? this.createdAt,
      countryCode: countryCode ?? this.countryCode,
      isTwoFactorEnabled: isTwoFactorEnabled ?? this.isTwoFactorEnabled,
      isBioMetricEnbled: isBioMetricEnbled ?? this.isBioMetricEnbled,
      signinType: signinType ?? this.signinType,
      token: token ?? this.token,
      streak: streak ?? this.streak,
      lastStreakUpdate: lastStreakUpdate ?? this.lastStreakUpdate,
      devices: devices ?? this.devices,
      isDeleted: isDeleted ?? this.isDeleted, // Set isDeleted value if provided
    );
  }
}
