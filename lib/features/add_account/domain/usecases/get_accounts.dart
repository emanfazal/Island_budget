import 'package:injectable/injectable.dart';
import 'package:spender/features/add_account/domain/models/account_model.dart';
import 'package:spender/features/add_account/domain/repository/add_account_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetAccountsUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  GetAccountsUsecaseInput({
    required this.filters,
  });
}

class GetAccountsUsecaseOutput extends Output {
  final List<AccountModel> accounts;
  GetAccountsUsecaseOutput({
    required this.accounts,
  });
}

@lazySingleton
class GetAccountsUsecase
    extends Usecase<GetAccountsUsecaseInput, GetAccountsUsecaseOutput> {
  final AddAccountRepository _addAccountRepository;

  GetAccountsUsecase({required AddAccountRepository addAccountRepository})
      : _addAccountRepository = addAccountRepository;

  @override
  Future<GetAccountsUsecaseOutput> call(GetAccountsUsecaseInput input) async {
    return await _addAccountRepository.getAccounts(input);
  }

  @override
  Stream<GetAccountsUsecaseOutput> callStream(GetAccountsUsecaseInput input) {
    throw UnimplementedError();
  }
}
