import 'package:injectable/injectable.dart';
import 'package:spender/features/notifications/domain/data/notifications_remote_datasource.dart';
import 'package:spender/features/notifications/domain/repository/notifications_repository.dart';
import 'package:spender/features/notifications/domain/usecases/get_notofications.dart';

////********** END IMPORTS **********////

@LazySingleton(as: NotificationsRepository)
class NotificationsRepositoryImp implements NotificationsRepository {
////********** START VARIABLES **********////
  final NotificationsRemoteDataSource _notificationsRemoteDataSource;
////********** END VARIABLES **********////

  NotificationsRepositoryImp({
////********** START RECEIVE VALUES **********////
    required NotificationsRemoteDataSource notificationsRemoteDataSource,
////********** END RECEIVE VALUES **********////
  }) :
////********** START SET VALUES **********////
        _notificationsRemoteDataSource = notificationsRemoteDataSource
////********** END SET VALUES **********////
  ;

////********** START METHODS **********////
  /// [GetNotoficationsUsecaseInput] is received to [getNotofications] method as parameter
  /// [GetNotoficationsUsecaseOutput] is returned from [getNotofications] method
  @override
  Future<GetNotoficationsUsecaseOutput> getNotofications(
      GetNotoficationsUsecaseInput input) async {
    return _notificationsRemoteDataSource.getNotofications(input);
  }

////********** END METHODS **********////
}
