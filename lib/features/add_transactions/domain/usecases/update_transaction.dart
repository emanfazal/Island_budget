import 'package:injectable/injectable.dart';
import 'package:spender/features/add_transactions/domain/model/transaction_model.dart';
import 'package:spender/features/add_transactions/domain/repository/add_transactions_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class UpdateTransactionUsecaseInput extends Input {
  final TransactionModel transactionModel;
  UpdateTransactionUsecaseInput({
    required this.transactionModel,
  });
}

class UpdateTransactionUsecaseOutput extends Output {
  UpdateTransactionUsecaseOutput();
}

@lazySingleton
class UpdateTransactionUsecase extends Usecase<UpdateTransactionUsecaseInput,
    UpdateTransactionUsecaseOutput> {
  final AddTransactionsRepository _addTransactionsRepository;

  UpdateTransactionUsecase(
      {required AddTransactionsRepository addTransactionsRepository})
      : _addTransactionsRepository = addTransactionsRepository;

  @override
  Future<UpdateTransactionUsecaseOutput> call(
      UpdateTransactionUsecaseInput input) async {
    return await _addTransactionsRepository.updateTransaction(input);
  }

  @override
  Stream<UpdateTransactionUsecaseOutput> callStream(
      UpdateTransactionUsecaseInput input) {
    throw UnimplementedError();
  }
}
