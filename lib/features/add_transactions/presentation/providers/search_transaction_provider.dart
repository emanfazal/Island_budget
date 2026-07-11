import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/domain/usecases/get_transaction.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class SearchTransactionProvider extends ChangeNotifier {
  Future<List<TransactionModel>> getSearchedTransactions(
      {required BuildContext context, required String query}) async {
    try {
      final getSearchItemusecase = sl<GetTransactionUsecase>();
      final input = GetTransactionUsecaseInput(
        filters: [
          QueryFilterModel(
              field: "userId",
              operator: 'isEqualTo',
              value: FirebaseAuth.instance.currentUser?.uid),
        ],
        query: query,
      );
      final output = await getSearchItemusecase(input);
      return output.transactions;
    } on MessageException {
      if (!context.mounted) return [];
      rethrow;
    }
  }
}
