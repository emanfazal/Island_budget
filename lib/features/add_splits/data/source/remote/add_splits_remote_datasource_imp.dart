import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/add_splits/domain/data/add_splits_remote_datasource.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/domain/usecases/add_split.dart';
import 'package:spender/features/add_splits/domain/usecases/delete_split.dart';
import 'package:spender/features/add_splits/domain/usecases/get_splits.dart';
import 'package:spender/features/add_splits/domain/usecases/update_split.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';
////********** END IMPORTS **********////

@LazySingleton(as: AddSplitsRemoteDataSource)
class AddSplitsRemoteDataSourceImp implements AddSplitsRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  AddSplitsRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;
  final firestore = FirebaseFirestore.instance;

////********** START METHODS **********////
  @override
  Future<AddSplitUsecaseOutput> addSplit(AddSplitUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.setDocument(
        collectionPath: "splits",
        docIds: [],
        data: input.splitGroup.toJson(),
      );

      _logger.i("Added split response id: $response");
      return AddSplitUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [GetSplitsUsecaseInput] is received to [getSplits] method as parameter
  /// [GetSplitsUsecaseOutput] is returned from [getSplits] method
  @override
  Future<GetSplitsUsecaseOutput> getSplits(GetSplitsUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("splits"),
        filters: input.filters,
      );
      final docs = response.docs.map((e) => e.data()).toList();
      final splits =
          docs.map((split) => SplitGroupModel.fromJson(split)).toList();
      _logger.i("Get splits response: $splits");
      return GetSplitsUsecaseOutput(splits: splits);
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [DeleteSplitUsecaseInput] is received to [deleteSplit] method as parameter
  /// [DeleteSplitUsecaseOutput] is returned from [deleteSplit] method
  @override
  Future<DeleteSplitUsecaseOutput> deleteSplit(
      DeleteSplitUsecaseInput input) async {
    try {
      await _networkCallHelper.deleteDocument(
        collectionPath: "splits",
        docIds: [input.splitId],
      );
      return DeleteSplitUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

  /// [UpdateSplitUsecaseInput] is received to [updateSplit] method as parameter
  /// [UpdateSplitUsecaseOutput] is returned from [updateSplit] method
  @override
  Future<UpdateSplitUsecaseOutput> updateSplit(
      UpdateSplitUsecaseInput input) async {
    try {
      await _networkCallHelper.setDocument(
        collectionPath: "splits",
        docIds: [input.splitGroup.id!],
        data: input.splitGroup.toJson(),
        merge: true,
      );
      return UpdateSplitUsecaseOutput();
    } on MessageException {
      rethrow;
    } catch (e) {
      _logger.e(e);
      throw MessageException(
          messageEnum: ExceptionMessagesEnum.somethingWentWrong);
    }
  }

////********** END METHODS **********////
}
