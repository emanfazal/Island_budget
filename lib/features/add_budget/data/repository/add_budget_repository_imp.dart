import 'package:injectable/injectable.dart';
import 'package:spender/features/add_budget/domain/data/add_budget_remote_datasource.dart';
import 'package:spender/features/add_budget/domain/repository/add_budget_repository.dart';
import 'package:spender/features/add_budget/domain/usecases/add_budget.dart';
import 'package:spender/features/add_budget/domain/usecases/get_budgets.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AddBudgetRepository)
class AddBudgetRepositoryImp implements AddBudgetRepository {
////********** START VARIABLES **********////
  final AddBudgetRemoteDataSource _addBudgetRemoteDataSource;
////********** END VARIABLES **********////

  AddBudgetRepositoryImp({
////********** START RECEIVE VALUES **********////
    required AddBudgetRemoteDataSource addBudgetRemoteDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _addBudgetRemoteDataSource = addBudgetRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [AddBudgetUsecaseInput] is received to [addBudget] method as parameter
  /// [AddBudgetUsecaseOutput] is returned from [addBudget] method
  @override
  Future<AddBudgetUsecaseOutput> addBudget(AddBudgetUsecaseInput input) async {
    return _addBudgetRemoteDataSource.addBudget(input);
  }

  /// [GetBudgetsUsecaseInput] is received to [getBudgets] method as parameter
  /// [GetBudgetsUsecaseOutput] is returned from [getBudgets] method
  @override
  Future<GetBudgetsUsecaseOutput> getBudgets(
      GetBudgetsUsecaseInput input) async {
    return _addBudgetRemoteDataSource.getBudgets(input);
  }

////********** END METHODS **********////
}
