import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spender/util/enums/app_enums.dart';

class AccountModel {
  final String? id;
  final String? userId;
  final AccountCategoryEnum? category;
  final BankAccountEnum? bankAccount;
  final DigitalWalletEnum? digitalWallet;
  final AccountTypeEnum? accountType;
  final String? nickName;
  final String? number;
  final double? balance;
  final Timestamp? createdAt;

  AccountModel({
    this.id,
    this.userId,
    this.category,
    this.bankAccount,
    this.digitalWallet,
    this.accountType,
    this.nickName,
    this.number,
    this.balance,
    this.createdAt,
  });

  /// ---------------------------
  /// FROM JSON
  /// ---------------------------
  factory AccountModel.fromJson(Map<String, dynamic> json, {String? id}) {
    return AccountModel(
      id: id ?? json['id'],
      userId: json['userId'],
      category: AccountCategoryEnum.fromString(json['category']),
      bankAccount: BankAccountEnum.fromString(json['bankAccount']),
      digitalWallet: DigitalWalletEnum.fromString(json['digitalWallet']),
      accountType: AccountTypeEnum.fromString(json['accountType']),
      nickName: json['nickName'],
      number: json['number'],
      balance: json['balance'],
      createdAt: json['createdAt'] ?? Timestamp.now(),
    );
  }

  /// ---------------------------
  /// TO JSON
  /// ---------------------------
  Map<String, dynamic> toJson() {
    return {
      "category": category?.name,
      "userId": userId,
      "bankAccount": bankAccount?.name,
      "digitalWallet": digitalWallet?.name,
      "accountType": accountType?.name,
      "nickName": nickName,
      "number": number,
      "balance": balance,
      "createdAt": createdAt,
    };
  }

  /// ---------------------------
  /// COPY WITH
  /// ---------------------------
  AccountModel copyWith({
    String? id,
    String? userId,
    AccountCategoryEnum? category,
    BankAccountEnum? bankAccount,
    DigitalWalletEnum? digitalWallet,
    AccountTypeEnum? accountType,
    String? nickName,
    String? number,
    double? balance,
    Timestamp? createdAt,
  }) {
    return AccountModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      category: category ?? this.category,
      bankAccount: bankAccount ?? this.bankAccount,
      digitalWallet: digitalWallet ?? this.digitalWallet,
      accountType: accountType ?? this.accountType,
      nickName: nickName ?? this.nickName,
      number: number ?? this.number,
      balance: balance ?? this.balance,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
