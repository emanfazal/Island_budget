import 'package:injectable/injectable.dart';
import 'package:spender/features/goals/domain/model/goal_model.dart';
import 'package:spender/features/goals/domain/repository/goals_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class UpdateGoalUsecaseInput extends Input {
  final GoalModel goal;
  UpdateGoalUsecaseInput({
    required this.goal,
  });
}

class UpdateGoalUsecaseOutput extends Output {
  UpdateGoalUsecaseOutput();
}

@lazySingleton
class UpdateGoalUsecase
    extends Usecase<UpdateGoalUsecaseInput, UpdateGoalUsecaseOutput> {
  final GoalsRepository _goalsRepository;

  UpdateGoalUsecase({required GoalsRepository goalsRepository})
      : _goalsRepository = goalsRepository;

  @override
  Future<UpdateGoalUsecaseOutput> call(UpdateGoalUsecaseInput input) async {
    return await _goalsRepository.updateGoal(input);
  }

  @override
  Stream<UpdateGoalUsecaseOutput> callStream(UpdateGoalUsecaseInput input) {
    throw UnimplementedError();
  }
}
