import 'package:injectable/injectable.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/domain/repository/add_transactions_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetTransactionUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  final String? query;

  GetTransactionUsecaseInput({
    required this.filters,
    this.query,
  });
}

class GetTransactionUsecaseOutput extends Output {
  final List<TransactionModel> transactions;
  GetTransactionUsecaseOutput({
    required this.transactions,
  });
}

@lazySingleton
class GetTransactionUsecase
    extends Usecase<GetTransactionUsecaseInput, GetTransactionUsecaseOutput> {
  final AddTransactionsRepository _addTransactionsRepository;

  GetTransactionUsecase(
      {required AddTransactionsRepository addTransactionsRepository})
      : _addTransactionsRepository = addTransactionsRepository;

  @override
  Future<GetTransactionUsecaseOutput> call(
      GetTransactionUsecaseInput input) async {
    return await _addTransactionsRepository.getTransaction(input);
  }

  @override
  Stream<GetTransactionUsecaseOutput> callStream(
      GetTransactionUsecaseInput input) {
    throw UnimplementedError();
  }
}
