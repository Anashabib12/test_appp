class LoginResponse{
  String? status;
  String? message;
  User? user;
  String? accessToken;
  String? refreshToken;

  LoginResponse(
      {this.status,
      this.message,
      this.user,
      this.accessToken,
      this.refreshToken});

  LoginResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['accessToken'] = this.accessToken;
    data['refreshToken'] = this.refreshToken;
    return data;
  }
}

class User {
  String? id;
  String? email;
  String? firstName;
  String? lastName;
  String? role;
  bool? isActive;
  String? image;
  String? companyId;

  User(
      {this.id,
      this.email,
      this.firstName,
      this.lastName,
      this.role,
      this.isActive,
      this.image,
      this.companyId});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    role = json['role'];
    isActive = json['isActive'];
    image = json['image'];
    companyId = json['companyId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['email'] = this.email;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['role'] = this.role;
    data['isActive'] = this.isActive;
    data['image'] = this.image;
    data['companyId'] = this.companyId;
    return data;
  }
}
