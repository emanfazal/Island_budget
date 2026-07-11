import 'package:injectable/injectable.dart';
import 'package:spender/features/add_budget/domain/models/budget_model.dart';
import 'package:spender/features/add_budget/domain/repository/add_budget_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetBudgetsUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  GetBudgetsUsecaseInput({
    required this.filters,
  });
}

class GetBudgetsUsecaseOutput extends Output {
  final List<BudgetModel> budgets;
  GetBudgetsUsecaseOutput({
    required this.budgets,
  });
}

@lazySingleton
class GetBudgetsUsecase
    extends Usecase<GetBudgetsUsecaseInput, GetBudgetsUsecaseOutput> {
  final AddBudgetRepository _addBudgetRepository;

  GetBudgetsUsecase({required AddBudgetRepository addBudgetRepository})
      : _addBudgetRepository = addBudgetRepository;

  @override
  Future<GetBudgetsUsecaseOutput> call(GetBudgetsUsecaseInput input) async {
    return await _addBudgetRepository.getBudgets(input);
  }

  @override
  Stream<GetBudgetsUsecaseOutput> callStream(GetBudgetsUsecaseInput input) {
    throw UnimplementedError();
  }
}
