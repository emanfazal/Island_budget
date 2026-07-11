import 'package:injectable/injectable.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/domain/repository/add_transactions_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class AddTransactionUsecaseInput extends Input {
  final TransactionModel transaction;
  AddTransactionUsecaseInput({
    required this.transaction,
  });
}

class AddTransactionUsecaseOutput extends Output {
  AddTransactionUsecaseOutput();
}

@lazySingleton
class AddTransactionUsecase
    extends Usecase<AddTransactionUsecaseInput, AddTransactionUsecaseOutput> {
  final AddTransactionsRepository _addTransactionsRepository;

  AddTransactionUsecase(
      {required AddTransactionsRepository addTransactionsRepository})
      : _addTransactionsRepository = addTransactionsRepository;

  @override
  Future<AddTransactionUsecaseOutput> call(
      AddTransactionUsecaseInput input) async {
    return await _addTransactionsRepository.addTransaction(input);
  }

  @override
  Stream<AddTransactionUsecaseOutput> callStream(
      AddTransactionUsecaseInput input) {
    throw UnimplementedError();
  }
}
