import 'package:injectable/injectable.dart';
import 'package:spender/features/add_splits/domain/repository/add_splits_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class DeleteSplitUsecaseInput extends Input {
  final String splitId;
  DeleteSplitUsecaseInput({
    required this.splitId,
  });
}

class DeleteSplitUsecaseOutput extends Output {
  DeleteSplitUsecaseOutput();
}

@lazySingleton
class DeleteSplitUsecase
    extends Usecase<DeleteSplitUsecaseInput, DeleteSplitUsecaseOutput> {
  final AddSplitsRepository _addSplitsRepository;

  DeleteSplitUsecase({required AddSplitsRepository addSplitsRepository})
      : _addSplitsRepository = addSplitsRepository;

  @override
  Future<DeleteSplitUsecaseOutput> call(DeleteSplitUsecaseInput input) async {
    return await _addSplitsRepository.deleteSplit(input);
  }

  @override
  Stream<DeleteSplitUsecaseOutput> callStream(DeleteSplitUsecaseInput input) {
    throw UnimplementedError();
  }
}
