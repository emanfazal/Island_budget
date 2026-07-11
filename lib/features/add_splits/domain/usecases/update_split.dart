import 'package:injectable/injectable.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/domain/repository/add_splits_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class UpdateSplitUsecaseInput extends Input {
  final SplitGroupModel splitGroup;
  UpdateSplitUsecaseInput({
    required this.splitGroup,
  });
}

class UpdateSplitUsecaseOutput extends Output {
  UpdateSplitUsecaseOutput();
}

@lazySingleton
class UpdateSplitUsecase
    extends Usecase<UpdateSplitUsecaseInput, UpdateSplitUsecaseOutput> {
  final AddSplitsRepository _addSplitsRepository;

  UpdateSplitUsecase({required AddSplitsRepository addSplitsRepository})
      : _addSplitsRepository = addSplitsRepository;

  @override
  Future<UpdateSplitUsecaseOutput> call(UpdateSplitUsecaseInput input) async {
    return await _addSplitsRepository.updateSplit(input);
  }

  @override
  Stream<UpdateSplitUsecaseOutput> callStream(UpdateSplitUsecaseInput input) {
    throw UnimplementedError();
  }
}
