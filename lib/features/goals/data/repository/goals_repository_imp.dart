import 'package:injectable/injectable.dart';
import 'package:spender/features/goals/domain/data/goals_remote_datasource.dart';
import 'package:spender/features/goals/domain/repository/goals_repository.dart';
import 'package:spender/features/goals/domain/usecases/add_contribution.dart';
import 'package:spender/features/goals/domain/usecases/add_goal.dart';
import 'package:spender/features/goals/domain/usecases/delete_contribution.dart';
import 'package:spender/features/goals/domain/usecases/delete_goal.dart';
import 'package:spender/features/goals/domain/usecases/get_contributions.dart';
import 'package:spender/features/goals/domain/usecases/get_goals.dart';
import 'package:spender/features/goals/domain/usecases/update_goal.dart';

////********** END IMPORTS **********////

@LazySingleton(as: GoalsRepository)
class GoalsRepositoryImp implements GoalsRepository {
////********** START VARIABLES **********////
  final GoalsRemoteDataSource _goalsRemoteDataSource;
////********** END VARIABLES **********////

  GoalsRepositoryImp({
////********** START RECEIVE VALUES **********////
    required GoalsRemoteDataSource goalsRemoteDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _goalsRemoteDataSource = goalsRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [AddGoalUsecaseInput] is received to [addGoal] method as parameter
  /// [AddGoalUsecaseOutput] is returned from [addGoal] method
  @override
  Future<AddGoalUsecaseOutput> addGoal(AddGoalUsecaseInput input) async {
    return _goalsRemoteDataSource.addGoal(input);
  }

  /// [UpdateGoalUsecaseInput] is received to [updateGoal] method as parameter
  /// [UpdateGoalUsecaseOutput] is returned from [updateGoal] method
  @override
  Future<UpdateGoalUsecaseOutput> updateGoal(
      UpdateGoalUsecaseInput input) async {
    return _goalsRemoteDataSource.updateGoal(input);
  }

  /// [DeleteGoalUsecaseInput] is received to [deleteGoal] method as parameter
  /// [DeleteGoalUsecaseOutput] is returned from [deleteGoal] method
  @override
  Future<DeleteGoalUsecaseOutput> deleteGoal(
      DeleteGoalUsecaseInput input) async {
    return _goalsRemoteDataSource.deleteGoal(input);
  }

  /// [GetGoalsUsecaseInput] is received to [getGoals] method as parameter
  /// [GetGoalsUsecaseOutput] is returned from [getGoals] method
  @override
  Future<GetGoalsUsecaseOutput> getGoals(GetGoalsUsecaseInput input) async {
    return _goalsRemoteDataSource.getGoals(input);
  }

  /// [AddContributionUsecaseInput] is received to [addContribution] method as parameter
  /// [AddContributionUsecaseOutput] is returned from [addContribution] method
  @override
  Future<AddContributionUsecaseOutput> addContribution(
      AddContributionUsecaseInput input) async {
    return _goalsRemoteDataSource.addContribution(input);
  }

  /// [DeleteContributionUsecaseInput] is received to [deleteContribution] method as parameter
  /// [DeleteContributionUsecaseOutput] is returned from [deleteContribution] method
  @override
  Future<DeleteContributionUsecaseOutput> deleteContribution(
      DeleteContributionUsecaseInput input) async {
    return _goalsRemoteDataSource.deleteContribution(input);
  }

  /// [GetContributionsUsecaseInput] is received to [getContributions] method as parameter
  /// [GetContributionsUsecaseOutput] is returned from [getContributions] method
  @override
  Future<GetContributionsUsecaseOutput> getContributions(
      GetContributionsUsecaseInput input) async {
    return _goalsRemoteDataSource.getContributions(input);
  }

////********** END METHODS **********////
}
