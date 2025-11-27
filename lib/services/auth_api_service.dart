// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'package:lgh/models/multipart_data.dart';
// import 'package:lgh/models/request_models/change_password_request_model.dart';
// import 'package:lgh/models/request_models/forgot_password_request_model.dart';
// import 'package:lgh/models/request_models/login_request_model.dart';
// import 'package:lgh/models/request_models/refresh_token_request_model.dart';
// import 'package:lgh/models/request_models/reset_password_request_model.dart';
// import 'package:lgh/models/request_models/update_profile_request_model.dart';
// import 'package:lgh/models/request_models/verify_otp_request_model.dart';
// import 'package:lgh/models/response_models/change_password_response_model.dart';
// import 'package:lgh/models/response_models/forgot_password_response_model.dart';
// import 'package:lgh/models/response_models/get_me_response.dart';
// import 'package:lgh/models/response_models/login_response_model.dart';
// import 'package:lgh/models/response_models/refresh_token_response_model.dart';
// import 'package:lgh/models/response_models/reset_password_response_model.dart';
// import 'package:lgh/models/response_models/verify_otp_response_model.dart';
// import 'package:lgh/models/response_models/get_tips_response_model.dart';
// import 'package:lgh/services/api_base_helper.dart';
// import 'package:lgh/utils/enums.dart';

// class AuthApiService {
//   final ApiService _apiService = ApiService.getInstance();

//   Future<LoginResponseModel> login({
//     required String email,
//     required String password,
//   }) async {
//     final request = LoginRequestModel(
//       email: email,
//       password: password,
//     );

//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.login,
//       requestType: RequestType.post,
//       requestBody: request,
//     );

//     return LoginResponseModel.fromJson(response);
//   }

//   Future<GetMeResponse> getMe() async {
//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.getMe,
//       requestType: RequestType.get,
//     );

//     return GetMeResponse.fromJson(response);
//   }

//   Future<GetMeResponse> updateProfile({
//     required String name,
//     required String company,
//     required String designation,
//     File? image,
//   }) async {
//     final request = UpdateProfileRequestModel(
//       name: name,
//       company: company,
//       designation: designation,
//     );

//     List<MultipartData>? files;
//     if (image != null) {
//       files = [
//         MultipartData(
//           file: XFile(image.path),
//           fieldName: 'image',
//         ),
//       ];
//     }

//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.updateProfile,
//       requestType: RequestType.multipartPatch,
//       requestBody: request,
//       files: files,
//     );

//     return GetMeResponse.fromJson(response);
//   }

//   Future<void> logout() async {
//     await _apiService.httpRequest(
//       endpoint: Endpoint.logout,
//       requestType: RequestType.post,
//     );
//   }

//   Future<RefreshTokenResponseModel> refreshToken({
//     required String refreshToken,
//   }) async {
//     final request = RefreshTokenRequestModel(
//       refreshToken: refreshToken,
//     );

//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.refreshToken,
//       requestType: RequestType.post,
//       requestBody: request,
//     );

//     return RefreshTokenResponseModel.fromJson(response);
//   }

//   Future<ChangePasswordResponseModel> changePassword({
//     required String currentPassword,
//     required String newPassword,
//   }) async {
//     final request = ChangePasswordRequestModel(
//       currentPassword: currentPassword,
//       newPassword: newPassword,
//     );

//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.changePassword,
//       requestType: RequestType.patch,
//       requestBody: request,
//     );

//     return ChangePasswordResponseModel.fromJson(response);
//   }

//   Future<ForgotPasswordResponseModel> forgotPassword({
//     required String email,
//   }) async {
//     final request = ForgotPasswordRequestModel(
//       email: email,
//     );

//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.updatePassword,
//       requestType: RequestType.post,
//       requestBody: request,
//     );

//     return ForgotPasswordResponseModel.fromJson(response);
//   }

//   Future<VerifyOtpResponseModel> verifyOtp({
//     required String otp,
//   }) async {
//     final request = VerifyOtpRequestModel(
//       otp: otp,
//     );

//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.resetPassword,
//       requestType: RequestType.post,
//       requestBody: request,
//     );

//     return VerifyOtpResponseModel.fromJson(response);
//   }

//   Future<ResetPasswordResponseModel> resetPassword({
//     required String email,
//     required String otp,
//     required String newPassword,
//     required String confirmPassword,
//   }) async {
//     final request = ResetPasswordRequestModel(
//       email: email,
//       otp: otp,
//       newPassword: newPassword,
//       confirmPassword: confirmPassword,
//     );

//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.resetPasswordWithNewPassword,
//       requestType: RequestType.post,
//       requestBody: request,
//     );

//     return ResetPasswordResponseModel.fromJson(response);
//   }

//   Future<GetTipsResponseModel> getTips({
//     int page = 1,
//     int limit = 10,
//   }) async {
//     final response = await _apiService.httpRequest(
//       endpoint: Endpoint.getTips,
//       requestType: RequestType.get,
//       queryParams: {
//         'page': page.toString(),
//         'limit': limit.toString(),
//       },
//     );

//     return GetTipsResponseModel.fromJson(response);
//   }
// }

