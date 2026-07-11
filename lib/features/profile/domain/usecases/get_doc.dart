import 'package:injectable/injectable.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetDocUsecaseInput extends Input {
  final String docId;
  GetDocUsecaseInput({
    required this.docId,
  });
}

class GetDocUsecaseOutput extends Output {
  final String docData;
  GetDocUsecaseOutput({
    required this.docData,
  });
}

@lazySingleton
class GetDocUsecase extends Usecase<GetDocUsecaseInput, GetDocUsecaseOutput> {
  final ProfileRepository _profileRepository;

  GetDocUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<GetDocUsecaseOutput> call(GetDocUsecaseInput input) async {
    return await _profileRepository.getDoc(input);
  }

  @override
  Stream<GetDocUsecaseOutput> callStream(GetDocUsecaseInput input) {
    throw UnimplementedError();
  }
}
