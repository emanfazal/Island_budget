import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/add_budget/domain/data/add_budget_remote_datasource.dart';
import 'package:spender/features/add_budget/domain/models/budget_model.dart';
import 'package:spender/features/add_budget/domain/usecases/add_budget.dart';
import 'package:spender/features/add_budget/domain/usecases/get_budgets.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AddBudgetRemoteDataSource)
class AddBudgetRemoteDataSourceImp implements AddBudgetRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  AddBudgetRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;
  final firestore = FirebaseFirestore.instance;
////********** START METHODS **********////
  @override
  Future<AddBudgetUsecaseOutput> addBudget(AddBudgetUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "budgets",
        docIds: [if (input.budget.id != null) input.budget.id!],
        data: input.budget.toJson(),
        merge: input.budget.id != null,
      );

      _logger.i("Added budget response id: $response");
      return AddBudgetUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetBudgetsUsecaseInput] is received to [getBudgets] method as parameter
  /// [GetBudgetsUsecaseOutput] is returned from [getBudgets] method
  @override
  Future<GetBudgetsUsecaseOutput> getBudgets(
      GetBudgetsUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("budgets"),
        filters: input.filters,
      );
      final docs = response.docs.map((e) => e.data()).toList();
      final budgets =
          docs.map((branch) => BudgetModel.fromJson(branch)).toList();
      _logger.i("Get budget response: $budgets");
      return GetBudgetsUsecaseOutput(budgets: budgets);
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
