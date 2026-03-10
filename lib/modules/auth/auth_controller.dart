import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskapp/modules/task/controllers/task_controller.dart';
import 'package:taskapp/services/auth_service.dart';
import 'package:taskapp/routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final emailController = TextEditingController();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var isLoading = false.obs;
  var errorMessage = "".obs;

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      errorMessage.value = "Please fill all fields";
      return;
    }

    try {
      errorMessage.value = "";
      isLoading.value = true;
      final user = await _authService.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      isLoading.value = false;

      if (user != null) {
        // Refresh TaskController to get new user's data
        if (Get.isRegistered<TaskController>()) {
          Get.find<TaskController>().onRefresh();
        }
        Get.offAllNamed(AppRoutes.homePage);
      }
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      errorMessage.value = _getFriendlyErrorMessage(e);
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = e.toString();
    }
  }

  Future<void> signup() async {
    if (emailController.text.isEmpty || 
        passwordController.text.isEmpty || 
        confirmPasswordController.text.isEmpty) {
      errorMessage.value = "Please fill all fields";
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      errorMessage.value = "Passwords do not match";
      return;
    }

    try {
      errorMessage.value = "";
      isLoading.value = true;
      final user = await _authService.signup(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      isLoading.value = false;

      if (user != null) {
        // Refresh TaskController to get new user's data
        if (Get.isRegistered<TaskController>()) {
          Get.find<TaskController>().onRefresh();
        }
        Get.offAllNamed(AppRoutes.homePage);
      }
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      errorMessage.value = _getFriendlyErrorMessage(e);
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = e.toString();
    }
  }

  String _getFriendlyErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return "The email address is badly formatted.";
      case 'user-disabled':
        return "This user account has been disabled.";
      case 'user-not-found':
        return "No user found with this email.";
      case 'wrong-password':
        return "Incorrect password. Please try again.";
      case 'email-already-in-use':
        return "This email is already registered. Please login instead.";
      case 'weak-password':
        return "The password is too weak.";
      case 'operation-not-allowed':
        return "Email/Password sign-in is not enabled.";
      case 'invalid-credential':
        return "Incorrect email or password.";
      default:
        return e.message ?? "An unexpected error occurred.";
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      errorMessage.value = "";
      isLoading.value = true;
      final user = await _authService.signInWithGoogle();
      isLoading.value = false;

      if (user != null) {
        // Refresh TaskController to get new user's data
        if (Get.isRegistered<TaskController>()) {
          Get.find<TaskController>().onRefresh();
        }
        Get.offAllNamed(AppRoutes.homePage);
      }
    } catch (e) {
      isLoading.value = false;
      if (e.toString().contains("ApiException: 10")) {
        errorMessage.value = "Google Sign-In configuration error. Please check SHA-1 and google-services.json.";
      } else if (e.toString().contains("sign_in_canceled")) {
        errorMessage.value = "Sign-in was canceled.";
      } else {
        errorMessage.value = e.toString();
      }
    }
  }

  Future<void> logout() async {
    Get.dialog(
      AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await _authService.logout();
              // Reset TaskController tasks on logout
              if (Get.isRegistered<TaskController>()) {
                Get.find<TaskController>().tasks.clear();
              }
              Get.offAllNamed(AppRoutes.loginPage);
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    super.onClose();
  }
}
