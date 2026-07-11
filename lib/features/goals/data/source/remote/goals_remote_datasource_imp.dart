import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/goals/domain/data/goals_remote_datasource.dart';
import 'package:spender/features/goals/domain/model/contribution_model.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/domain/usecases/add_contribution.dart';
import 'package:spender/features/goals/domain/usecases/add_goal.dart';
import 'package:spender/features/goals/domain/usecases/delete_contribution.dart';
import 'package:spender/features/goals/domain/usecases/delete_goal.dart';
import 'package:spender/features/goals/domain/usecases/get_contributions.dart';
import 'package:spender/features/goals/domain/usecases/get_goals.dart';
import 'package:spender/features/goals/domain/usecases/update_goal.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

////********** END IMPORTS **********////

@LazySingleton(as: GoalsRemoteDataSource)
class GoalsRemoteDataSourceImp implements GoalsRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  GoalsRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;
  final firestore = FirebaseFirestore.instance;
////********** START METHODS **********////
  @override
  Future<AddGoalUsecaseOutput> addGoal(AddGoalUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "goals",
        docIds: [],
        data: input.goal.toJson(),
      );

      _logger.i("Added goal response id: $response");
      return AddGoalUsecaseOutput(goalId: response);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [UpdateGoalUsecaseInput] is received to [updateGoal] method as parameter
  /// [UpdateGoalUsecaseOutput] is returned from [updateGoal] method
  @override
  Future<UpdateGoalUsecaseOutput> updateGoal(
      UpdateGoalUsecaseInput input) async {
    try {
      await _networkCallHelper.setDocument(
        collectionPath: "goals",
        docIds: [input.goal.id!],
        data: input.goal.toJson(),
        merge: true,
      );
      return UpdateGoalUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [DeleteGoalUsecaseInput] is received to [deleteGoal] method as parameter
  /// [DeleteGoalUsecaseOutput] is returned from [deleteGoal] method
  @override
  Future<DeleteGoalUsecaseOutput> deleteGoal(
      DeleteGoalUsecaseInput input) async {
    try {
      await _networkCallHelper.deleteDocument(
        collectionPath: "goals",
        docIds: [input.goalId],
      );
      return DeleteGoalUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetGoalsUsecaseInput] is received to [getGoals] method as parameter
  /// [GetGoalsUsecaseOutput] is returned from [getGoals] method
  @override
  Future<GetGoalsUsecaseOutput> getGoals(GetGoalsUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("goals"),
        filters: input.filters,
      );
      final docs = response.docs.map((e) => e.data()).toList();
      final goals = docs.map((split) => GoalModel.fromJson(split)).toList();
      _logger.i("Get goals response: $goals");
      return GetGoalsUsecaseOutput(goals: goals);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [AddContributionUsecaseInput] is received to [addContribution] method as parameter
  /// [AddContributionUsecaseOutput] is returned from [addContribution] method
  @override
  Future<AddContributionUsecaseOutput> addContribution(
      AddContributionUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "contributions",
        docIds: [],
        data: input.contribution.toJson(),
      );

      _logger.i("Added contribution response id: $response");
      return AddContributionUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [DeleteContributionUsecaseInput] is received to [deleteContribution] method as parameter
  /// [DeleteContributionUsecaseOutput] is returned from [deleteContribution] method
  @override
  Future<DeleteContributionUsecaseOutput> deleteContribution(
      DeleteContributionUsecaseInput input) async {
    try {
      await _networkCallHelper.deleteDocument(
        collectionPath: "contributions",
        docIds: [input.contributionId],
      );
      return DeleteContributionUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetContributionsUsecaseInput] is received to [getContributions] method as parameter
  /// [GetContributionsUsecaseOutput] is returned from [getContributions] method
  @override
  Future<GetContributionsUsecaseOutput> getContributions(
      GetContributionsUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("contributions"),
        filters: input.filters,
      );
      final docs = response.docs.map((e) => e.data()).toList();
      final contributions = docs
          .map((contribution) => ContributionModel.fromJson(contribution))
          .toList();
      _logger.i("Get contributions response: $contributions");
      return GetContributionsUsecaseOutput(contributions: contributions);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

////********** END METHODS **********////
}
