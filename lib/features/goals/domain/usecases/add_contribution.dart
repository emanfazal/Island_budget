import 'package:injectable/injectable.dart';
import 'package:spender/features/goals/domain/model/contribution_model.dart';
import 'package:spender/features/goals/domain/repository/goals_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class AddContributionUsecaseInput extends Input {
  final ContributionModel contribution;
  AddContributionUsecaseInput({
    required this.contribution,
  });
}

class AddContributionUsecaseOutput extends Output {
  AddContributionUsecaseOutput();
}

@lazySingleton
class AddContributionUsecase
    extends Usecase<AddContributionUsecaseInput, AddContributionUsecaseOutput> {
  final GoalsRepository _goalsRepository;

  AddContributionUsecase({required GoalsRepository goalsRepository})
      : _goalsRepository = goalsRepository;

  @override
  Future<AddContributionUsecaseOutput> call(
      AddContributionUsecaseInput input) async {
    return await _goalsRepository.addContribution(input);
  }

  @override
  Stream<AddContributionUsecaseOutput> callStream(
      AddContributionUsecaseInput input) {
    throw UnimplementedError();
  }
}
