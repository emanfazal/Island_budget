import 'package:injectable/injectable.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/domain/repository/add_splits_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class AddSplitUsecaseInput extends Input {
  final SplitGroupModel splitGroup;
  AddSplitUsecaseInput({
    required this.splitGroup,
  });
}

class AddSplitUsecaseOutput extends Output {
  AddSplitUsecaseOutput();
}

@lazySingleton
class AddSplitUsecase
    extends Usecase<AddSplitUsecaseInput, AddSplitUsecaseOutput> {
  final AddSplitsRepository _addSplitsRepository;

  AddSplitUsecase({required AddSplitsRepository addSplitsRepository})
      : _addSplitsRepository = addSplitsRepository;

  @override
  Future<AddSplitUsecaseOutput> call(AddSplitUsecaseInput input) async {
    return await _addSplitsRepository.addSplit(input);
  }

  @override
  Stream<AddSplitUsecaseOutput> callStream(AddSplitUsecaseInput input) {
    throw UnimplementedError();
  }
}
