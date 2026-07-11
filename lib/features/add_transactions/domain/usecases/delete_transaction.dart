import 'package:injectable/injectable.dart';
import 'package:spender/features/add_transactions/domain/repository/add_transactions_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class DeleteTransactionUsecaseInput extends Input {
  final String transactionId;
  DeleteTransactionUsecaseInput({required this.transactionId});
}

class DeleteTransactionUsecaseOutput extends Output {
  DeleteTransactionUsecaseOutput();
}

@lazySingleton
class DeleteTransactionUsecase extends Usecase<DeleteTransactionUsecaseInput,
    DeleteTransactionUsecaseOutput> {
  final AddTransactionsRepository _addTransactionsRepository;

  DeleteTransactionUsecase(
      {required AddTransactionsRepository addTransactionsRepository})
      : _addTransactionsRepository = addTransactionsRepository;

  @override
  Future<DeleteTransactionUsecaseOutput> call(
      DeleteTransactionUsecaseInput input) async {
    return await _addTransactionsRepository.deleteTransaction(input);
  }

  @override
  Stream<DeleteTransactionUsecaseOutput> callStream(
      DeleteTransactionUsecaseInput input) {
    throw UnimplementedError();
  }
}
