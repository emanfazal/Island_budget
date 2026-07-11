import 'package:injectable/injectable.dart';
import 'package:spender/features/goals/domain/repository/goals_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class DeleteContributionUsecaseInput extends Input {
  final String contributionId;
  DeleteContributionUsecaseInput({
    required this.contributionId,
  });
}

class DeleteContributionUsecaseOutput extends Output {
  DeleteContributionUsecaseOutput();
}

@lazySingleton
class DeleteContributionUsecase extends Usecase<DeleteContributionUsecaseInput,
    DeleteContributionUsecaseOutput> {
  final GoalsRepository _goalsRepository;

  DeleteContributionUsecase({required GoalsRepository goalsRepository})
      : _goalsRepository = goalsRepository;

  @override
  Future<DeleteContributionUsecaseOutput> call(
      DeleteContributionUsecaseInput input) async {
    return await _goalsRepository.deleteContribution(input);
  }

  @override
  Stream<DeleteContributionUsecaseOutput> callStream(
      DeleteContributionUsecaseInput input) {
    throw UnimplementedError();
  }
}
