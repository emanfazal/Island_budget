import 'package:injectable/injectable.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/domain/repository/add_account_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class UpdateAccountUsecaseInput extends Input {
  final AccountModel account;
  UpdateAccountUsecaseInput({
    required this.account,
  });
}

class UpdateAccountUsecaseOutput extends Output {
  UpdateAccountUsecaseOutput();
}

@lazySingleton
class UpdateAccountUsecase
    extends Usecase<UpdateAccountUsecaseInput, UpdateAccountUsecaseOutput> {
  final AddAccountRepository _addAccountRepository;

  UpdateAccountUsecase({required AddAccountRepository addAccountRepository})
      : _addAccountRepository = addAccountRepository;

  @override
  Future<UpdateAccountUsecaseOutput> call(
      UpdateAccountUsecaseInput input) async {
    return await _addAccountRepository.updateAccount(input);
  }

  @override
  Stream<UpdateAccountUsecaseOutput> callStream(
      UpdateAccountUsecaseInput input) {
    throw UnimplementedError();
  }
}
