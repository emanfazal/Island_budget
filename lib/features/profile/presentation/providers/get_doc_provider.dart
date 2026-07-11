import 'package:flutter/material.dart';
import 'package:spender/features/profile/domain/usecases/get_doc.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class GetDocProvider extends ChangeNotifier {
  String aboutus = '';
  String privacyPolicy = '';
  String terms = '';
  String contactUs = '';

  Future<void> getAboutUs() async {
    try {
      final getDocUsecase = sl<GetDocUsecase>();
      final getDocUsecaseOutput =
          await getDocUsecase(GetDocUsecaseInput(docId: 'aboutUs'));
      aboutus = getDocUsecaseOutput.docData;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> getPrivacyPolicy() async {
    try {
      final getDocUsecase = sl<GetDocUsecase>();
      final getDocUsecaseOutput =
          await getDocUsecase(GetDocUsecaseInput(docId: 'privacy'));
      privacyPolicy = getDocUsecaseOutput.docData;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> getTerms() async {
    try {
      final getDocUsecase = sl<GetDocUsecase>();
      final getDocUsecaseOutput =
          await getDocUsecase(GetDocUsecaseInput(docId: 'terms'));
      terms = getDocUsecaseOutput.docData;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> getContactUs() async {
    try {
      final getDocUsecase = sl<GetDocUsecase>();
      final getDocUsecaseOutput =
          await getDocUsecase(GetDocUsecaseInput(docId: 'contactUs'));
      contactUs = getDocUsecaseOutput.docData;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }
}
