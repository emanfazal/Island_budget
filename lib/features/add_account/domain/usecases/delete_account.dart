import 'package:injectable/injectable.dart';
import 'package:spender/features/add_account/domain/repository/add_account_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class DeleteAccountUsecaseInput extends Input {
  final String accountId;
  DeleteAccountUsecaseInput({required this.accountId});

}

class DeleteAccountUsecaseOutput extends Output {
  DeleteAccountUsecaseOutput();
}

@lazySingleton
class DeleteAccountUsecase
    extends Usecase<DeleteAccountUsecaseInput, DeleteAccountUsecaseOutput> {
  final AddAccountRepository _addAccountRepository;

  DeleteAccountUsecase({required AddAccountRepository addAccountRepository})
      : _addAccountRepository = addAccountRepository;

  @override
  Future<DeleteAccountUsecaseOutput> call(
      DeleteAccountUsecaseInput input) async {
    return await _addAccountRepository.deleteAccount(input);
  }

  @override
  Stream<DeleteAccountUsecaseOutput> callStream(
      DeleteAccountUsecaseInput input) {
    throw UnimplementedError();
  }
}
