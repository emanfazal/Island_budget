import 'package:injectable/injectable.dart';
import 'package:spender/features/goals/domain/model/contribution_model.dart';
import 'package:spender/features/goals/domain/repository/goals_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetContributionsUsecaseInput extends Input {
  List<QueryFilterModel> filters;
  GetContributionsUsecaseInput({
    required this.filters,
  });
}

class GetContributionsUsecaseOutput extends Output {
  List<ContributionModel> contributions;
  GetContributionsUsecaseOutput({
    required this.contributions,
  });
}

@lazySingleton
class GetContributionsUsecase extends Usecase<GetContributionsUsecaseInput,
    GetContributionsUsecaseOutput> {
  final GoalsRepository _goalsRepository;

  GetContributionsUsecase({required GoalsRepository goalsRepository})
      : _goalsRepository = goalsRepository;

  @override
  Future<GetContributionsUsecaseOutput> call(
      GetContributionsUsecaseInput input) async {
    return await _goalsRepository.getContributions(input);
  }

  @override
  Stream<GetContributionsUsecaseOutput> callStream(
      GetContributionsUsecaseInput input) {
    throw UnimplementedError();
  }
}
