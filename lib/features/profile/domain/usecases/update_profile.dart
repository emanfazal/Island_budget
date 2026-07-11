import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:spender/features/auth/domain/model/user_model.dart';
import 'package:spender/features/profile/domain/repository/profile_repository.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class UpdateProfileUsecaseInput extends Input {
  final UserModel user;
  final File? image;
  UpdateProfileUsecaseInput({
    required this.user,
    this.image,
  });
}

class UpdateProfileUsecaseOutput extends Output {
  UpdateProfileUsecaseOutput();
}

@lazySingleton
class UpdateProfileUsecase
    extends Usecase<UpdateProfileUsecaseInput, UpdateProfileUsecaseOutput> {
  final ProfileRepository _profileRepository;

  UpdateProfileUsecase({required ProfileRepository profileRepository})
      : _profileRepository = profileRepository;

  @override
  Future<UpdateProfileUsecaseOutput> call(
      UpdateProfileUsecaseInput input) async {
    return await _profileRepository.updateProfile(input);
  }

  @override
  Stream<UpdateProfileUsecaseOutput> callStream(
      UpdateProfileUsecaseInput input) {
    throw UnimplementedError();
  }
}
