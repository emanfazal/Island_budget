import 'package:injectable/injectable.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/domain/repository/goals_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetGoalsUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  GetGoalsUsecaseInput({
    required this.filters,
  });
}

class GetGoalsUsecaseOutput extends Output {
  final List<GoalModel> goals;
  GetGoalsUsecaseOutput({
    required this.goals,
  });
}

@lazySingleton
class GetGoalsUsecase
    extends Usecase<GetGoalsUsecaseInput, GetGoalsUsecaseOutput> {
  final GoalsRepository _goalsRepository;

  GetGoalsUsecase({required GoalsRepository goalsRepository})
      : _goalsRepository = goalsRepository;

  @override
  Future<GetGoalsUsecaseOutput> call(GetGoalsUsecaseInput input) async {
    return await _goalsRepository.getGoals(input);
  }

  @override
  Stream<GetGoalsUsecaseOutput> callStream(GetGoalsUsecaseInput input) {
    throw UnimplementedError();
  }
}
