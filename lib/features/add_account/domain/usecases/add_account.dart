import 'package:injectable/injectable.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/domain/repository/add_account_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class AddAccountUsecaseInput extends Input {
  final AccountModel account;
  AddAccountUsecaseInput({
    required this.account,
  });
}

class AddAccountUsecaseOutput extends Output {
  AddAccountUsecaseOutput();
}

@lazySingleton
class AddAccountUsecase
    extends Usecase<AddAccountUsecaseInput, AddAccountUsecaseOutput> {
  final AddAccountRepository _addAccountRepository;

  AddAccountUsecase({required AddAccountRepository addAccountRepository})
      : _addAccountRepository = addAccountRepository;

  @override
  Future<AddAccountUsecaseOutput> call(AddAccountUsecaseInput input) async {
    return await _addAccountRepository.addAccount(input);
  }

  @override
  Stream<AddAccountUsecaseOutput> callStream(AddAccountUsecaseInput input) {
    throw UnimplementedError();
  }
}
