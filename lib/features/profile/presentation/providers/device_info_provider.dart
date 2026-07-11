import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/profile/domain/models/android_device_model.dart';
import 'package:spender/features/profile/domain/models/ios_device_model.dart';
import 'package:spender/features/profile/domain/usecases/delete_device.dart';
import 'package:spender/features/profile/domain/usecases/get_devices.dart';
import 'package:spender/features/profile/domain/usecases/get_ios_devices.dart';
import 'package:spender/features/profile/domain/usecases/save_device.dart';
import 'package:spender/features/profile/domain/usecases/save_ios_device.dart';
import 'package:spender/features/profile/presentation/providers/profile_provider.dart';
import 'package:spender/helpers/network_call_helper/query_filter_model.dart';
import 'package:spender/util/di/di.dart';
import 'package:spender/util/exceptions/message_exception.dart';

class DeviceInfoProvider extends ChangeNotifier {
  Future<void> getDeviceInfo(BuildContext context) async {
    try {
      final deviceInfo = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        AndroidDeviceInfo android = await deviceInfo.androidInfo;
        final saveDeviceUsecase = sl<SaveDeviceUsecase>();
        final AndroidDeviceModel androidModel = AndroidDeviceModel(
            userId: FirebaseAuth.instance.currentUser!.uid,
            deviceId: android.id,
            brand: android.brand,
            model: android.model,
            name: android.name,
            versionRelease: android.version.release);
        await saveDeviceUsecase(SaveDeviceUsecaseInput(device: androidModel));
        if (!context.mounted) return;
        final profileProvider =
            Provider.of<ProfileProvider>(context, listen: false);
        await profileProvider.getUser(context);
        final devices = profileProvider.user?.devices ?? [];
        if (!devices.contains(android.id)) {
          devices.add(android.id);
        }
        final user = profileProvider.user!.copyWith(devices: devices);
        if (!context.mounted) return;
        await profileProvider.updateProfile(context: context, value: user);
      } else if (Platform.isIOS) {
        IosDeviceInfo ios = await deviceInfo.iosInfo;
        final saveDeviceUsecase = sl<SaveIosDeviceUsecase>();
        final IosDeviceModel iosModel = IosDeviceModel(
            userId: FirebaseAuth.instance.currentUser!.uid,
            name: ios.name,
            model: ios.model,
            systemName: ios.systemName,
            systemVersion: ios.systemVersion,
            deviceId: ios.identifierForVendor);
        await saveDeviceUsecase(SaveIosDeviceUsecaseInput(device: iosModel));
        if (!context.mounted) return;
        final profileProvider =
            Provider.of<ProfileProvider>(context, listen: false);
        await profileProvider.getUser(context);
        final devices = profileProvider.user?.devices ?? [];
        if (!devices.contains(ios.identifierForVendor)) {
          devices.add(ios.identifierForVendor ?? "");
        }
        final user = profileProvider.user!.copyWith(devices: devices);
        if (!context.mounted) return;
        await profileProvider.updateProfile(context: context, value: user);
      }
    } on MessageException {
      rethrow;
    }
  }

  Future<bool> checkLoginStatus(BuildContext context) async {
    try {
      final deviceInfo = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        AndroidDeviceInfo android = await deviceInfo.androidInfo;
        if (!context.mounted) return false;
        final profielProvider =
            Provider.of<ProfileProvider>(context, listen: false);
        await profielProvider.getUser(context);
        if (profielProvider.user == null) return false;
        final devices = profielProvider.user!.devices ?? [];
        for (var device in devices) {
          if (device == android.id) return true;
        }
        return false;
      } else if (Platform.isIOS) {
        IosDeviceInfo ios = await deviceInfo.iosInfo;
        if (!context.mounted) return false;

        final profielProvider =
            Provider.of<ProfileProvider>(context, listen: false);
        await profielProvider.getUser(context);
        if (profielProvider.user == null) return false;
        final devices = profielProvider.user!.devices ?? [];
        for (var device in devices) {
          if (device == ios.identifierForVendor) return true;
        }
        return false;
      }
      return false;
    } on MessageException {
      rethrow;
    }
  }

  /// remove all devices except this'
  Future<void> removeDevices(BuildContext context) async {
    try {
      final deviceInfo = DeviceInfoPlugin();
      String deviceId = "";
      if (Platform.isAndroid) {
        AndroidDeviceInfo android = await deviceInfo.androidInfo;
        deviceId = android.id;
      } else if (Platform.isIOS) {
        IosDeviceInfo ios = await deviceInfo.iosInfo;
        deviceId = ios.identifierForVendor ?? "";
      }
      if (!context.mounted) return;
      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      await profileProvider.getUser(context);
      final devices = profileProvider.user?.devices ?? [];
      final user = profileProvider.user!.copyWith(devices: [deviceId]);
      if (!context.mounted) return;
      await profileProvider.updateProfile(context: context, value: user);
      if (!context.mounted) return;
      for (var device in devices) {
        if (device != deviceId) {
          await deleteDevice(context: context, deviceId: device);
        }
      }
    } on MessageException {
      rethrow;
    }
  }

  Future<void> deleteDevice(
      {required BuildContext context, required String deviceId}) async {
    try {
      final removeDeviceUsecase = sl<DeleteDeviceUsecase>();
      await removeDeviceUsecase(DeleteDeviceUsecaseInput(deviceId: deviceId));
      if (!context.mounted) return;
      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      await profileProvider.getUser(context);
      final devices = profileProvider.user?.devices;
      devices?.remove(deviceId);
      final user = profileProvider.user!.copyWith(devices: devices);
      if (!context.mounted) return;
      await profileProvider.updateProfile(context: context, value: user);
    } on MessageException {
      rethrow;
    }
  }

  List<AndroidDeviceModel> androidDevices = [];
  List<IosDeviceModel> iosDevices = [];

  Future<void> getDevices() async {
    try {
      final getDeviceUsecase = sl<GetDevicesUsecase>();
      final output = await getDeviceUsecase(GetDevicesUsecaseInput(
        filters: [
          QueryFilterModel(
              field: "userId",
              operator: "isEqualTo",
              value: FirebaseAuth.instance.currentUser?.uid)
        ],
      ));
      androidDevices = output.devices;
      final getIosDeviceUsecase = sl<GetIosDevicesUsecase>();
      final iosOutput = await getIosDeviceUsecase(GetIosDevicesUsecaseInput(
        filters: [
          QueryFilterModel(
              field: "userId",
              operator: "isEqualTo",
              value: FirebaseAuth.instance.currentUser?.uid)
        ],
      ));
      iosDevices = iosOutput.devices;
      notifyListeners();
    } on MessageException {
      rethrow;
    }
  }
}
