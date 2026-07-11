import 'package:injectable/injectable.dart';
import 'package:spender/features/notifications/domain/model/notification_model.dart';
import 'package:spender/features/notifications/domain/repository/notifications_repository.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/infrastructure/usecase.dart';
import 'package:spender/infrastructure/usecase_input.dart';
import 'package:spender/infrastructure/usecase_output.dart';

class GetNotoficationsUsecaseInput extends Input {
  final List<QueryFilterModel> filters;
  GetNotoficationsUsecaseInput({
    required this.filters,
  });
}

class GetNotoficationsUsecaseOutput extends Output {
  final List<NotificationModel> notifications;
  GetNotoficationsUsecaseOutput({
    required this.notifications,
  });
}

@lazySingleton
class GetNotoficationsUsecase extends Usecase<GetNotoficationsUsecaseInput,
    GetNotoficationsUsecaseOutput> {
  final NotificationsRepository _notificationsRepository;

  GetNotoficationsUsecase(
      {required NotificationsRepository notificationsRepository})
      : _notificationsRepository = notificationsRepository;

  @override
  Future<GetNotoficationsUsecaseOutput> call(
      GetNotoficationsUsecaseInput input) async {
    return await _notificationsRepository.getNotofications(input);
  }

  @override
  Stream<GetNotoficationsUsecaseOutput> callStream(
      GetNotoficationsUsecaseInput input) {
    throw UnimplementedError();
  }
}
