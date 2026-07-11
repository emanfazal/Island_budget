import 'package:injectable/injectable.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/domain/repository/add_splits_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetSplitsUsecaseInput extends Input {
  final List<QueryFilterModel> filters;

  GetSplitsUsecaseInput({
    required this.filters,
  });
}

class GetSplitsUsecaseOutput extends Output {
  final List<SplitGroupModel> splits;
  GetSplitsUsecaseOutput({
    required this.splits,
  });
}

@lazySingleton
class GetSplitsUsecase
    extends Usecase<GetSplitsUsecaseInput, GetSplitsUsecaseOutput> {
  final AddSplitsRepository _addSplitsRepository;

  GetSplitsUsecase({required AddSplitsRepository addSplitsRepository})
      : _addSplitsRepository = addSplitsRepository;

  @override
  Future<GetSplitsUsecaseOutput> call(GetSplitsUsecaseInput input) async {
    return await _addSplitsRepository.getSplits(input);
  }

  @override
  Stream<GetSplitsUsecaseOutput> callStream(GetSplitsUsecaseInput input) {
    throw UnimplementedError();
  }
}
