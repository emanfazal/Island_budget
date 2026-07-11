import 'package:spender/features/notifications/domain/usecases/get_notofications.dart';
import 'package:spender/infrastructure/datasource.dart';

////********** END IMPORTS **********////

abstract class NotificationsRemoteDataSource extends DataSource {
  ////********** START METHODS **********////
  /// [GetNotoficationsUsecaseInput] is received to [getNotofications] method as parameter
  /// [GetNotoficationsUsecaseOutput] is returned from [getNotofications] method
  Future<GetNotoficationsUsecaseOutput> getNotofications(
      GetNotoficationsUsecaseInput input);

////********** END METHODS **********////
}
