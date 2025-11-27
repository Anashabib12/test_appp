import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';


class AuthController extends GetxController {
  // final AuthApiService _authApiService = AuthApiService();
  // final StorageService _storageService = Get.find<StorageService>();

  // // Form controllers
  // final emailController = TextEditingController();
  // final passwordController = TextEditingController();
  
  // // Forgot password form controllers
  // final forgotPasswordEmailController = TextEditingController();
  // final otpController = TextEditingController();
  // final newPasswordController = TextEditingController();
  // final confirmPasswordController = TextEditingController();

  // // Form keys
  // final formKey = GlobalKey<FormState>();
  // final forgotPasswordFormKey = GlobalKey<FormState>();
  // final otpFormKey = GlobalKey<FormState>();
  // final resetPasswordFormKey = GlobalKey<FormState>();

  // // Observables
  // final isPasswordVisible = false.obs;
  // final isNewPasswordVisible = false.obs;
  // final isConfirmPasswordVisible = false.obs;

  // @override
  // void onClose() {
  //   emailController.dispose();
  //   passwordController.dispose();
  //   forgotPasswordEmailController.dispose();
  //   otpController.dispose();
  //   newPasswordController.dispose();
  //   confirmPasswordController.dispose();
  //   super.onClose();
  // }

  // // Toggle password visibility
  // void togglePasswordVisibility() {
  //   isPasswordVisible.value = !isPasswordVisible.value;
  // }

  // // Toggle new password visibility
  // void toggleNewPasswordVisibility() {
  //   isNewPasswordVisible.value = !isNewPasswordVisible.value;
  // }

  // // Toggle confirm password visibility
  // void toggleConfirmPasswordVisibility() {
  //   isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  // }

  // // Email validation
  // String? validateEmail(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Email is required';
  //   }
    
  //   // Email regex pattern
  //   final emailRegex = RegExp(
  //     r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  //   );
    
  //   if (!emailRegex.hasMatch(value)) {
  //     return 'Please enter a valid email';
  //   }
    
  //   return null;
  // }

  // // Password validation
  // String? validatePassword(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Password is required';
  //   }
    
  //   if (value.length < 6) {
  //     return 'Password must be at least 6 characters';
  //   }
    
  //   return null;
  // }

  // // OTP validation
  // String? validateOtp(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'OTP is required';
  //   }
    
  //   if (value.length != 6) {
  //     return 'OTP must be 6 digits';
  //   }
    
  //   return null;
  // }

  // // Confirm password validation
  // String? validateConfirmPassword(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Confirm password is required';
  //   }
    
  //   if (value != newPasswordController.text) {
  //     return 'Passwords do not match';
  //   }
    
  //   return null;
  // }

  // // Refresh token method
  // Future<bool> refreshAccessToken() async {
  //   try {
  //     final String? currentRefreshToken = _storageService.getRefreshToken();
      
  //     if (currentRefreshToken == null || currentRefreshToken.isEmpty) {
  //       log('No refresh token available');
  //       return false;
  //     }

  //     log('Refreshing access token...');

  //     final response = await _authApiService.refreshToken(
  //       refreshToken: currentRefreshToken,
  //     );

  //     // Save new tokens
  //     await _storageService.saveAccessToken(response.accessToken);
  //     await _storageService.saveRefreshToken(response.refreshToken);

  //     log('Token refresh successful');
  //     return true;
      
  //   } on ApiException catch (e) {
  //     log('API Exception during token refresh: ${e.toString()}');
      
  //     // If refresh token is invalid, clear storage and logout
  //     if (e.message.contains('invalid') || e.message.contains('expired')) {
  //       await _storageService.clear();
  //       Get.offAllNamed(BotNavBar.routeName);
  //     }
      
  //     return false;
      
  //   } on AppException catch (e) {
  //     log('App Exception during token refresh: ${e.toString()}');
  //     return false;
      
  //   } catch (e) {
  //     log('Unexpected error during token refresh: ${e.toString()}');
  //     return false;
  //   }
  // }

  // // Logout method
  // Future<void> logout() async {
  //   try {
  //     await EasyLoading.show(
  //       status: 'Logging out...',
  //       maskType: EasyLoadingMaskType.black,
  //     );

  //     // Call logout API
  //     await _authApiService.logout();

  //     // Clear all stored data after successful API call
  //     await _storageService.clear();

  //     await EasyLoading.dismiss();

  //     // Show success message
  //     await EasyLoading.showSuccess(
  //       'Logged out successfully!',
  //       duration: const Duration(seconds: 1),
  //     );

  //     // Navigate to onboarding
  //     Get.offAllNamed(BotNavBar.routeName);
      
  //   } on ApiException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('API Exception during logout: ${e.toString()}');
      
  //     // Even if API fails, clear local data
  //     await _storageService.clear();
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 2),
  //     );
      
  //     // Still navigate to login screen
  //     Get.offAllNamed(BotNavBar.routeName);
      
  //   } on AppException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('App Exception during logout: ${e.toString()}');
      
  //     // Even if API fails, clear local data
  //     await _storageService.clear();
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 2),
  //     );
      
  //     // Still navigate to login screen
  //     Get.offAllNamed(BotNavBar.routeName);
      
  //   } catch (e) {
  //     await EasyLoading.dismiss();
  //     log('Unexpected error during logout: ${e.toString()}');
      
  //     // Even if API fails, clear local data
  //     await _storageService.clear();
      
  //     Get.snackbar(
  //       'Warning',
  //       'Logged out locally. Network error occurred.',
  //       snackPosition: SnackPosition.TOP,
  //       backgroundColor: Colors.orange,
  //       colorText: Colors.white,
  //       duration: const Duration(seconds: 2),
  //     );
      
  //     // Still navigate to login screen
  //     Get.offAllNamed(BotNavBar.routeName);
  //   }
  // }

  // // Login method
  // Future<void> login() async {
  //   // Validate form
  //   if (!formKey.currentState!.validate()) {
  //     return;
  //   }

  //   try {
  //     await EasyLoading.show(
  //       status: 'Logging in...',
  //       maskType: EasyLoadingMaskType.black,
  //     );

  //     final LoginResponseModel response = await _authApiService.login(
  //       email: emailController.text.trim(),
  //       password: passwordController.text,
  //     );

  //     // Save tokens and user data
  //     await _storageService.saveAccessToken(response.accessToken);
  //     await _storageService.saveRefreshToken(response.refreshToken);
  //     await _storageService.saveUserData(
  //       jsonEncode(response.user.toJson()),
  //     );

  //     await EasyLoading.dismiss();

  //     // Show success message
  //     await EasyLoading.showSuccess(
  //       response.message ?? 'Login successful!',
  //       duration: const Duration(seconds: 2),
  //     );

  //     // Navigate based on company status
  //     if (response.user.hasCompany) {
  //       // Navigate to user bot nav bar
  //       log('Navigating to User Bot Nav Bar');
  //       Get.offAllNamed(UserBotNavBar.routeName);
  //       Get.snackbar(
  //         'Success',
  //         'Welcome back, ${response.user.firstName}!',
  //         snackPosition: SnackPosition.TOP,
  //         backgroundColor: Colors.green,
  //         colorText: Colors.white,
  //         duration: const Duration(seconds: 3),
  //       );
  //     } else {
  //       // Navigate to invitation code screen
  //       log('Navigating to Invitation Code Screen');
  //       Get.offAllNamed(InvitationCodeScreen.routeName);
  //     }

  //     // Clear form
  //     emailController.clear();
  //     passwordController.clear();

  //   } on ApiException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('API Exception: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 3),
  //     );
      
    
  //   } on AppException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('App Exception: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 3),
  //     );
      
  //   } catch (e) {
  //     await EasyLoading.dismiss();
  //     log('Unexpected error: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       'Something went wrong!',
  //       duration: const Duration(seconds: 3),
  //     );
      
  //   }
  // }

  // // Forgot password method
  // Future<void> forgotPassword() async {
  //   // Validate form
  //   if (!forgotPasswordFormKey.currentState!.validate()) {
  //     return;
  //   }

  //   try {
  //     await EasyLoading.show(
  //       status: 'Sending OTP...',
  //       maskType: EasyLoadingMaskType.black,
  //     );

  //     final response = await _authApiService.forgotPassword(
  //       email: forgotPasswordEmailController.text.trim(),
  //     );

  //     await EasyLoading.dismiss();

  //     // Show success message
  //     await EasyLoading.showSuccess(
  //       response.message ?? 'OTP sent successfully!',
  //       duration: const Duration(seconds: 2),
  //     );

  //     // Navigate to OTP screen
  //     Get.toNamed('/otp');

  //   } on ApiException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('API Exception: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 3),
  //     );
      
  //   } on AppException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('App Exception: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 3),
  //     );
      
  //   } catch (e) {
  //     await EasyLoading.dismiss();
  //     log('Unexpected error: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       'Failed to send OTP',
  //       duration: const Duration(seconds: 3),
  //     );
  //   }
  // }

  // // Verify OTP method
  // Future<void> verifyOtp() async {
  //   // Validate OTP
  //   if (otpController.text.isEmpty || otpController.text.length != 6) {
  //     Get.snackbar(
  //       'Error',
  //       'Please enter a valid 6-digit OTP',
  //       snackPosition: SnackPosition.TOP,
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //     );
  //     return;
  //   }

  //   try {
  //     await EasyLoading.show(
  //       status: 'Verifying OTP...',
  //       maskType: EasyLoadingMaskType.black,
  //     );

  //     final response = await _authApiService.verifyOtp(
  //       otp: otpController.text,
  //     );

  //     await EasyLoading.dismiss();

  //     // Show success message
  //     await EasyLoading.showSuccess(
  //       response.message ?? 'OTP verified successfully!',
  //       duration: const Duration(seconds: 2),
  //     );

  //     // Navigate to reset password screen
  //     Get.toNamed('/reset-pass');

  //   } on ApiException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('API Exception: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 3),
  //     );
      
  //   } on AppException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('App Exception: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 3),
  //     );
      
  //   } catch (e) {
  //     await EasyLoading.dismiss();
  //     log('Unexpected error: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       'Failed to verify OTP',
  //       duration: const Duration(seconds: 3),
  //     );
  //   }
  // }

  // // Reset password method
  // Future<void> resetPassword() async {
  //   // Validate form
  //   if (!resetPasswordFormKey.currentState!.validate()) {
  //     return;
  //   }

  //   try {
  //     await EasyLoading.show(
  //       status: 'Resetting password...',
  //       maskType: EasyLoadingMaskType.black,
  //     );

  //     final response = await _authApiService.resetPassword(
  //       email: forgotPasswordEmailController.text.trim(),
  //       otp: otpController.text,
  //       newPassword: newPasswordController.text,
  //       confirmPassword: confirmPasswordController.text,
  //     );

  //     await EasyLoading.dismiss();

  //     // Show success message
  //     await EasyLoading.showSuccess(
  //       response.message ?? 'Password reset successfully!',
  //       duration: const Duration(seconds: 2),
  //     );

  //     // Clear all form controllers
  //     forgotPasswordEmailController.clear();
  //     otpController.clear();
  //     newPasswordController.clear();
  //     confirmPasswordController.clear();

  //     // Navigate to login screen
  //     Get.offAllNamed(BotNavBar.routeName);

  //   } on ApiException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('API Exception: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 3),
  //     );
      
  //   } on AppException catch (e) {
  //     await EasyLoading.dismiss();
  //     log('App Exception: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       e.message,
  //       duration: const Duration(seconds: 3),
  //     );
      
  //   } catch (e) {
  //     await EasyLoading.dismiss();
  //     log('Unexpected error: ${e.toString()}');
      
  //     await EasyLoading.showError(
  //       'Failed to reset password',
  //       duration: const Duration(seconds: 3),
  //     );
  //   }
  // }
}

