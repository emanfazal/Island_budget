import 'package:spender/features/goals/domain/usecases/add_contribution.dart';
import 'package:spender/features/goals/domain/usecases/add_goal.dart';
import 'package:spender/features/goals/domain/usecases/delete_contribution.dart';
import 'package:spender/features/goals/domain/usecases/delete_goal.dart';
import 'package:spender/features/goals/domain/usecases/get_contributions.dart';
import 'package:spender/features/goals/domain/usecases/get_goals.dart';
import 'package:spender/features/goals/domain/usecases/update_goal.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class GoalsRemoteDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [AddGoalUsecaseInput] is received to [addGoal] method as parameter
  /// [AddGoalUsecaseOutput] is returned from [addGoal] method
  Future<AddGoalUsecaseOutput> addGoal(AddGoalUsecaseInput input);

  /// [UpdateGoalUsecaseInput] is received to [updateGoal] method as parameter
  /// [UpdateGoalUsecaseOutput] is returned from [updateGoal] method
  Future<UpdateGoalUsecaseOutput> updateGoal(UpdateGoalUsecaseInput input);

  /// [DeleteGoalUsecaseInput] is received to [deleteGoal] method as parameter
  /// [DeleteGoalUsecaseOutput] is returned from [deleteGoal] method
  Future<DeleteGoalUsecaseOutput> deleteGoal(DeleteGoalUsecaseInput input);

  /// [GetGoalsUsecaseInput] is received to [getGoals] method as parameter
  /// [GetGoalsUsecaseOutput] is returned from [getGoals] method
  Future<GetGoalsUsecaseOutput> getGoals(GetGoalsUsecaseInput input);

  /// [AddContributionUsecaseInput] is received to [addContribution] method as parameter
  /// [AddContributionUsecaseOutput] is returned from [addContribution] method
  Future<AddContributionUsecaseOutput> addContribution(
      AddContributionUsecaseInput input);

  /// [DeleteContributionUsecaseInput] is received to [deleteContribution] method as parameter
  /// [DeleteContributionUsecaseOutput] is returned from [deleteContribution] method
  Future<DeleteContributionUsecaseOutput> deleteContribution(
      DeleteContributionUsecaseInput input);

  /// [GetContributionsUsecaseInput] is received to [getContributions] method as parameter
  /// [GetContributionsUsecaseOutput] is returned from [getContributions] method
  Future<GetContributionsUsecaseOutput> getContributions(
      GetContributionsUsecaseInput input);

////********** END METHODS **********////
}
