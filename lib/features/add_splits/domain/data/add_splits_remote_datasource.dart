import 'package:spender/features/add_splits/domain/usecases/add_split.dart';
import 'package:spender/features/add_splits/domain/usecases/delete_split.dart';
import 'package:spender/features/add_splits/domain/usecases/get_splits.dart';
import 'package:spender/features/add_splits/domain/usecases/update_split.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class AddSplitsRemoteDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [AddSplitUsecaseInput] is received to [addSplit] method as parameter
  /// [AddSplitUsecaseOutput] is returned from [addSplit] method
  Future<AddSplitUsecaseOutput> addSplit(AddSplitUsecaseInput input);

  /// [GetSplitsUsecaseInput] is received to [getSplits] method as parameter
  /// [GetSplitsUsecaseOutput] is returned from [getSplits] method
  Future<GetSplitsUsecaseOutput> getSplits(GetSplitsUsecaseInput input);

  /// [DeleteSplitUsecaseInput] is received to [deleteSplit] method as parameter
  /// [DeleteSplitUsecaseOutput] is returned from [deleteSplit] method
  Future<DeleteSplitUsecaseOutput> deleteSplit(DeleteSplitUsecaseInput input);

  /// [UpdateSplitUsecaseInput] is received to [updateSplit] method as parameter
  /// [UpdateSplitUsecaseOutput] is returned from [updateSplit] method
  Future<UpdateSplitUsecaseOutput> updateSplit(UpdateSplitUsecaseInput input);

////********** END METHODS **********////
}
