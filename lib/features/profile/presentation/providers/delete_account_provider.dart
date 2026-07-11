import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/profile/presentation/providers/logout_provider.dart';
import 'package:spender/util/exceptions/message_exception.dart';
import 'package:spender/util/exceptions/exception_messages_enum.dart';

class DeleteAccountProvider with ChangeNotifier {
  bool _isDeleted = false;
  bool get isDeleted => _isDeleted;

  Future<void> deleteAccount(BuildContext context) async {
    final logoutProvider = Provider.of<LogoutProvider>(context, listen: false);

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.networkRequestFailed,
      );
    }

    try {
      final userDoc =
      FirebaseFirestore.instance.collection('users').doc(user.uid);

      // Soft-delete Firestore user
      await userDoc.update({
        'is_deleted': true,
        'deleted_at': FieldValue.serverTimestamp(),
      });

      // Optional: Remove devices if you have DeviceInfoProvider logic
      // await Provider.of<DeviceInfoProvider>(context, listen: false).removeDevices(context);

      // Sign out user
      await logoutProvider.logout(context);

      // Update local state
      _isDeleted = true;
      notifyListeners();

      // Show bottom sheet to inform the user
      if (context.mounted) {
        showModalBottomSheet<void>(
          context: context,
          builder: (BuildContext ctx) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Account Deleted",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Your account has been deleted successfully.",
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                    },
                    child: const Text("OK"),
                  ),
                ],
              ),
            );
          },
        );
      }
    } on FirebaseException catch (e) {
      print("Firebase error during account deletion: $e");
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.networkRequestFailed,
      );
    } catch (e) {
      print("Unknown error during account deletion: $e");
      throw MessageException(
        messageEnum: ExceptionMessagesEnum.networkRequestFailed,
      );
    }
  }
}
