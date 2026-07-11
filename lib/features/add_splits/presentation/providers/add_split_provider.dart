import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/add_splits/domain/models/split_group_model.dart';
import 'package:spender/features/add_splits/domain/models/split_participant_model.dart';
import 'package:spender/features/add_splits/domain/usecases/add_split.dart';
import 'package:spender/features/add_splits/domain/usecases/delete_split.dart';
import 'package:spender/features/add_splits/domain/usecases/get_splits.dart';
import 'package:spender/features/add_splits/domain/usecases/update_split.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class AddSplitProvider extends ChangeNotifier {
  void setValues(SplitGroupModel split) {
    groupNameController.text = split.groupName ?? '';
    dateController.text = DateFormat.yMd().format(split.splitDate!.toDate());
    totalAmountController.text = split.totalAmount.toString();
    participants = split.participants ?? [SplitParticipantModel(id: 1)];
    nameControllers =
        participants.map((p) => TextEditingController(text: p.name)).toList();
    paidControllers = participants
        .map((p) => TextEditingController(text: p.paid.toString()))
        .toList();
    owesControllers = participants
        .map((p) => TextEditingController(text: p.owes.toString()))
        .toList();
    selectedDate = split.splitDate!.toDate();
    notifyListeners();
  }

  /// controllers
  final TextEditingController groupNameController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController totalAmountController = TextEditingController();
  List<TextEditingController> nameControllers = [TextEditingController()];
  List<TextEditingController> paidControllers = [TextEditingController()];
  List<TextEditingController> owesControllers = [TextEditingController()];

  List<SplitParticipantModel> participants = [SplitParticipantModel(id: 1)];
  void addParticipant() {
    participants.add(SplitParticipantModel(id: participants.length + 1));
    nameControllers.add(TextEditingController());
    paidControllers.add(TextEditingController());
    owesControllers.add(TextEditingController());
    notifyListeners();
  }

  void removeParticipant(int id) {
    participants.removeWhere((participant) => participant.id == id);
    notifyListeners();
  }

  void updateParticipant(SplitParticipantModel participant) {
    final index = participants.indexWhere((p) => p.id == participant.id);
    participants[index] = participant;
    calculateSplit();
    notifyListeners();
    log(participants.toString());
  }

  bool autoCalculate = true;
  void toggleAutoCalculate() {
    autoCalculate = !autoCalculate;
    notifyListeners();
  }

  double totalBill = 0.0;

  void calculateSplit() {
    double totalPaid = 0;
    for (var participant in participants) {
      totalPaid += participant.owes ?? 0;
    }
    if (autoCalculate && participants.isNotEmpty) {
      totalBill = totalPaid;
      totalAmountController.text = totalPaid.toStringAsFixed(2);
    }
  }

  DateTime selectedDate = DateTime.now();
  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primary,
              onPrimary: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primaryText,
              surface: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .secondaryBackground,
              onSurface: Provider.of<ThemeProvider>(context, listen: false)
                  .colors
                  .primaryText,
            ),
            dialogTheme: DialogThemeData(
                backgroundColor:
                    Provider.of<ThemeProvider>(context, listen: false)
                        .colors
                        .secondaryBackground),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      selectedDate = picked;
      dateController.text = DateFormat('yyyy-MM-dd').format(selectedDate);
    }
  }

  Future<void> addSplit(BuildContext context) async {
    try {
      SplitGroupModel split = SplitGroupModel(
        userId: FirebaseAuth.instance.currentUser?.uid,
        groupName: groupNameController.text,
        splitDate: Timestamp.fromDate(selectedDate),
        totalAmount: double.parse(totalAmountController.text),
        participants: participants,
      );
      final addSplitUsecase = sl<AddSplitUsecase>();
      await addSplitUsecase(AddSplitUsecaseInput(splitGroup: split));

      await getSplits();
      if (!context.mounted) return;

      clearValues();
    } on MessageException {
      rethrow;
    }
  }

  Future<void> updateSplit(
      {required BuildContext context, required String splitId}) async {
    try {
      SplitGroupModel split = SplitGroupModel(
        id: splitId,
        userId: FirebaseAuth.instance.currentUser?.uid,
        groupName: groupNameController.text,
        splitDate: Timestamp.fromDate(selectedDate),
        totalAmount: double.parse(totalAmountController.text),
        participants: participants,
      );
      final updateSplitUsecase = sl<UpdateSplitUsecase>();
      await updateSplitUsecase(UpdateSplitUsecaseInput(splitGroup: split));

      await getSplits();
      if (!context.mounted) return;

      clearValues();
    } on MessageException {
      rethrow;
    }
  }

  /// delete split
  Future<void> deleteSplit(
      {required BuildContext context, required String splitId}) async {
    try {
      final deleteSplitUsecase = sl<DeleteSplitUsecase>();
      await deleteSplitUsecase(DeleteSplitUsecaseInput(splitId: splitId));
      await getSplits();
      if (!context.mounted) return;
    } on MessageException {
      rethrow;
    }
  }

  List<SplitGroupModel> splits = [];
  Future<void> getSplits() async {
    try {
      final getSplitsUsecase = sl<GetSplitsUsecase>();
      final output = await getSplitsUsecase(GetSplitsUsecaseInput(filters: [
        QueryFilterModel(
            field: "userId",
            operator: "isEqualTo",
            value: FirebaseAuth.instance.currentUser?.uid)
      ]));
      splits = output.splits;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }

  void clearValues() {
    groupNameController.clear();
    dateController.clear();
    totalAmountController.clear();
    participants = [SplitParticipantModel(id: 1)];
    nameControllers = [TextEditingController()];
    paidControllers = [TextEditingController()];
    owesControllers = [TextEditingController()];
    notifyListeners();
  }
}
