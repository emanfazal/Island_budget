import 'package:injectable/injectable.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/domain/repository/goals_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class AddGoalUsecaseInput extends Input {
  final GoalModel goal;
  AddGoalUsecaseInput({
    required this.goal,
  });
}

class AddGoalUsecaseOutput extends Output {
  final String goalId;
  AddGoalUsecaseOutput({
    required this.goalId,
  });
}

@lazySingleton
class AddGoalUsecase
    extends Usecase<AddGoalUsecaseInput, AddGoalUsecaseOutput> {
  final GoalsRepository _goalsRepository;

  AddGoalUsecase({required GoalsRepository goalsRepository})
      : _goalsRepository = goalsRepository;

  @override
  Future<AddGoalUsecaseOutput> call(AddGoalUsecaseInput input) async {
    return await _goalsRepository.addGoal(input);
  }

  @override
  Stream<AddGoalUsecaseOutput> callStream(AddGoalUsecaseInput input) {
    throw UnimplementedError();
  }
}
