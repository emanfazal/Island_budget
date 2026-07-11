import 'package:injectable/injectable.dart';
import 'package:spender/features/add_splits/domain/data/add_splits_remote_datasource.dart';
import 'package:spender/features/add_splits/domain/repository/add_splits_repository.dart';
import 'package:spender/features/add_splits/domain/usecases/add_split.dart';
import 'package:spender/features/add_splits/domain/usecases/delete_split.dart';
import 'package:spender/features/add_splits/domain/usecases/get_splits.dart';
import 'package:spender/features/add_splits/domain/usecases/update_split.dart';

////********** END IMPORTS **********////

@LazySingleton(as: AddSplitsRepository)
class AddSplitsRepositoryImp implements AddSplitsRepository {
////********** START VARIABLES **********////
  final AddSplitsRemoteDataSource _addSplitsRemoteDataSource;
////********** END VARIABLES **********////

  AddSplitsRepositoryImp({
////********** START RECEIVE VALUES **********////
    required AddSplitsRemoteDataSource addSplitsRemoteDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _addSplitsRemoteDataSource = addSplitsRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [AddSplitUsecaseInput] is received to [addSplit] method as parameter
  /// [AddSplitUsecaseOutput] is returned from [addSplit] method
  @override
  Future<AddSplitUsecaseOutput> addSplit(AddSplitUsecaseInput input) async {
    return _addSplitsRemoteDataSource.addSplit(input);
  }

  /// [GetSplitsUsecaseInput] is received to [getSplits] method as parameter
  /// [GetSplitsUsecaseOutput] is returned from [getSplits] method
  @override
  Future<GetSplitsUsecaseOutput> getSplits(GetSplitsUsecaseInput input) async {
    return _addSplitsRemoteDataSource.getSplits(input);
  }

  /// [DeleteSplitUsecaseInput] is received to [deleteSplit] method as parameter
  /// [DeleteSplitUsecaseOutput] is returned from [deleteSplit] method
  @override
  Future<DeleteSplitUsecaseOutput> deleteSplit(
      DeleteSplitUsecaseInput input) async {
    return _addSplitsRemoteDataSource.deleteSplit(input);
  }

  /// [UpdateSplitUsecaseInput] is received to [updateSplit] method as parameter
  /// [UpdateSplitUsecaseOutput] is returned from [updateSplit] method
  @override
  Future<UpdateSplitUsecaseOutput> updateSplit(
      UpdateSplitUsecaseInput input) async {
    return _addSplitsRemoteDataSource.updateSplit(input);
  }

////********** END METHODS **********////
}
