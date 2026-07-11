import 'package:injectable/injectable.dart';
import 'package:spender/features/add_budget/domain/models/budget_model.dart';
import 'package:spender/features/add_budget/domain/repository/add_budget_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class AddBudgetUsecaseInput extends Input {
  final BudgetModel budget;
  AddBudgetUsecaseInput({
    required this.budget,
  });
}

class AddBudgetUsecaseOutput extends Output {
  AddBudgetUsecaseOutput();
}

@lazySingleton
class AddBudgetUsecase
    extends Usecase<AddBudgetUsecaseInput, AddBudgetUsecaseOutput> {
  final AddBudgetRepository _addBudgetRepository;

  AddBudgetUsecase({required AddBudgetRepository addBudgetRepository})
      : _addBudgetRepository = addBudgetRepository;

  @override
  Future<AddBudgetUsecaseOutput> call(AddBudgetUsecaseInput input) async {
    return await _addBudgetRepository.addBudget(input);
  }

  @override
  Stream<AddBudgetUsecaseOutput> callStream(AddBudgetUsecaseInput input) {
    throw UnimplementedError();
  }
}
