// // // delete_user_account_usecase.dart
// // import 'package:injectable/injectable.dart';
// // import 'package:spender/features/add_account/domain/usecases/delete_account.dart';
// // import 'package:spender/features/auth/domain/repository/auth_repository.dart';
// // import 'package:spender/infrastructure/usecase.dart';
// // import 'package:spender/infrastructure/usecase_input.dart';
// // import 'package:spender/infrastructure/usecase_output.dart';
// //
// //
// // class DeleteUserAccountInputUseCase extends Input {
// //   final String id;
// //   DeleteUserAccountInputUseCase({
// //     required this.id,
// //   });
// // }
// //
// // class DeleteUserAccountUsecaseOutput extends Output {
// //   DeleteUserAccountUsecaseOutput();
// // }
// //
// // @lazySingleton
// // class DeleteUserAccountUsecase
// //     extends Usecase<DeleteUserAccountInputUseCase, DeleteUserAccountUsecaseOutput> {
// //   final AuthRepository _authRepository;
// //
// //   DeleteUserAccountUsecase({required AuthRepository authRepository})
// //       : _authRepository = authRepository;
// //
// //   @override
// //   Future<DeleteUserAccountUsecaseOutput> call(DeleteUserAccountInputUseCase input) async {
// //     await _authRepository.deleteUserAccount(input as DeleteAccountUsecaseInput);
// //     return DeleteUserAccountUsecaseOutput();
// //   }
// //
// //   @override
// //   Stream<DeleteUserAccountUsecaseOutput> callStream(DeleteUserAccountInputUseCase input) {
// //     throw UnimplementedError();
// //   }
// // }
// import 'package:injectable/injectable.dart';
// import 'package:spender/features/auth/domain/repository/auth_repository.dart';
// import 'package:spender/infrastructure/usecase.dart';
// import 'package:spender/infrastructure/usecase_input.dart';
// import 'package:spender/infrastructure/usecase_output.dart';
//
// class DeleteUserAccountInput extends Input {
//   final String userId;
//   DeleteUserAccountInput({required this.userId});
// }
//
// class DeleteUserAccountOutput extends Output {
//   DeleteUserAccountOutput();
// }
//
// @lazySingleton
// class DeleteUserAccountUsecase
//     extends Usecase<DeleteUserAccountInput, DeleteUserAccountOutput> {
//   final AuthRepository _authRepository;
//
//   DeleteUserAccountUsecase({required AuthRepository authRepository})
//       : _authRepository = authRepository;
//
//   @override
//   Future<DeleteUserAccountOutput> call(DeleteUserAccountInput input) async {
//     await _authRepository.softDeleteAccount(input.userId);
//     return DeleteUserAccountOutput();
//   }
//
//   @override
//   Stream<DeleteUserAccountOutput> callStream(DeleteUserAccountInput input) {
//     // TODO: implement callStream
//     throw UnimplementedError();
//   }
//
//
// }
