import 'package:injectable/injectable.dart';
import 'package:spender/features/goals/domain/repository/goals_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class DeleteGoalUsecaseInput extends Input {
  final String goalId;
  DeleteGoalUsecaseInput({
    required this.goalId,
  });
}

class DeleteGoalUsecaseOutput extends Output {
  DeleteGoalUsecaseOutput();
}

@lazySingleton
class DeleteGoalUsecase
    extends Usecase<DeleteGoalUsecaseInput, DeleteGoalUsecaseOutput> {
  final GoalsRepository _goalsRepository;

  DeleteGoalUsecase({required GoalsRepository goalsRepository})
      : _goalsRepository = goalsRepository;

  @override
  Future<DeleteGoalUsecaseOutput> call(DeleteGoalUsecaseInput input) async {
    return await _goalsRepository.deleteGoal(input);
  }

  @override
  Stream<DeleteGoalUsecaseOutput> callStream(DeleteGoalUsecaseInput input) {
    throw UnimplementedError();
  }
}
