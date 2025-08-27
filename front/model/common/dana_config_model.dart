class DanaConfigModel {
  DanaConfigModel({
      this.wealthLevelPublicChatLimit, 
      this.charmLevelPublicChatLimit, 
      this.wealthLevelMessageLimit,
      this.vipLevelPublicChatLimit,
      this.vipLevelMessageLimit,
      this.sendPublicChatPictureVipLevel,
      this.sendPublicChatPictureUrl,
      this.publicChatLuckyMessageTimes,
      this.snapchatLogin,
      this.charmLevelMessageLimit,
      this.googleLoginType});

  DanaConfigModel.fromJson(dynamic json) {
    publicChatLuckyMessageTimes = json['publicChatLuckyMessageTimes'];
    wealthLevelPublicChatLimit = json['wealthLevelPublicChatLimit'];
    charmLevelPublicChatLimit = json['charmLevelPublicChatLimit'];
    wealthLevelMessageLimit = json['wealthLevelMessageLimit'];
    charmLevelMessageLimit = json['charmLevelMessageLimit'];
    vipLevelPublicChatLimit = json['vipLevelPublicChatLimit'];
    vipLevelMessageLimit = json['vipLevelMessageLimit'];
    sendPublicChatPictureVipLevel = json['sendPublicChatPictureVipLevel'];
    sendPublicChatPictureUrl = json['sendPublicChatPictureUrl'];
    snapchatLogin = json['snapchatLogin'];
    /// 测试新版授权方式【方便修改代码测试】
    // googleLoginType = kDebugMode? 2: json['googleLoginType'];
    googleLoginType = json['googleLoginType'];
  }
  int? wealthLevelPublicChatLimit;
  int? charmLevelPublicChatLimit;
  int? wealthLevelMessageLimit;
  int? charmLevelMessageLimit;
  int? vipLevelPublicChatLimit;
  int? vipLevelMessageLimit;
  int? publicChatLuckyMessageTimes;
  int? sendPublicChatPictureVipLevel;
  String? sendPublicChatPictureUrl;
  int? snapchatLogin;
  /// 1 旧版 2 新版[auth2 认证方式]
  /// 为空则默认使用旧版
  int? googleLoginType;
}