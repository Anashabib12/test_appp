import 'package:test_app/models/base_request.dart';

class RefreshTokenRequestModel extends BaseRequest {
  final String refreshToken;

  const RefreshTokenRequestModel({
    required this.refreshToken,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      'refreshToken': refreshToken,
    };
  }

  factory RefreshTokenRequestModel.fromJson(Map<String, dynamic> json) {
    return RefreshTokenRequestModel(
      refreshToken: json['refreshToken'] as String,
    );
  }
}

