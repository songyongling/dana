class LoginPhoneModel {
  LoginPhoneModel({
      this.loginToken, 
      this.changePasswordToken,});

  LoginPhoneModel.fromJson(dynamic json) {
    loginToken = json['loginToken'];
    changePasswordToken = json['changePasswordToken'];
  }
  String? loginToken;
  String? changePasswordToken;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['loginToken'] = loginToken;
    map['changePasswordToken'] = changePasswordToken;
    return map;
  }

}