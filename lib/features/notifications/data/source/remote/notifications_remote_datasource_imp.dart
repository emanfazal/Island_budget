import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:spender/features/notifications/domain/data/notifications_remote_datasource.dart';
import 'package:spender/features/notifications/domain/model/notification_model.dart';
import 'package:spender/features/notifications/domain/usecases/get_notofications.dart';
import 'package:spender/helpers/network_call_helper/network_call_helper.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';
import 'package:spender/util/exceptions/message_exception.dart';
////********** END IMPORTS **********////

@LazySingleton(as: NotificationsRemoteDataSource)
class NotificationsRemoteDataSourceImp
    implements NotificationsRemoteDataSource {
  final Logger _logger;
  final NetworkCallHelper _networkCallHelper;

  NotificationsRemoteDataSourceImp({
    required Logger logger,
    required NetworkCallHelper networkCallHelper,
  })  : _logger = logger,
        _networkCallHelper = networkCallHelper;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

////********** START METHODS **********////
  @override
  Future<GetNotoficationsUsecaseOutput> getNotofications(
      GetNotoficationsUsecaseInput input) async {
    try {
      final response = await _networkCallHelper.queryDocuments(
        collectionPath: firestore.collection("notifications"),
        filters: input.filters,
      );

      final docs = response.docs.map((e) => e.data()).toList();
      final notifications =
          docs.map((branch) => NotificationModel.fromJson(branch)).toList();
      _logger.i("Get notifications response: $notifications");
      return GetNotoficationsUsecaseOutput(notifications: notifications);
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
