/// id : 1
/// beautyUid : "33333"
/// uid : "105"
/// status : 1
/// effectiveTime : 1716960622
/// createdAt : 1714368622
/// updatedAt : 1714368622
/// wearStatus : 2

class BeautyAccountInfo {
  BeautyAccountInfo({
    this.id,
    this.beautyUid,
    this.uid,
    this.status,
    this.effectiveTime,
    this.createdAt,
    this.updatedAt,
    this.wearStatus,
  });

  BeautyAccountInfo.fromJson(dynamic json) {
    id = json['id'];
    beautyUid = json['beautyUid'];
    uid = json['uid'];
    status = json['status'];
    effectiveTime = json['effectiveTime'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    wearStatus = json['wearStatus'];
  }
  num? id;
  String? beautyUid;
  String? uid;
  num? status;
  num? effectiveTime;
  num? createdAt;
  num? updatedAt;
  num? wearStatus;
  BeautyAccountInfo copyWith({
    num? id,
    String? beautyUid,
    String? uid,
    num? status,
    num? effectiveTime,
    num? createdAt,
    num? updatedAt,
    num? wearStatus,
  }) =>
      BeautyAccountInfo(
        id: id ?? this.id,
        beautyUid: beautyUid ?? this.beautyUid,
        uid: uid ?? this.uid,
        status: status ?? this.status,
        effectiveTime: effectiveTime ?? this.effectiveTime,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        wearStatus: wearStatus ?? this.wearStatus,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['beautyUid'] = beautyUid;
    map['uid'] = uid;
    map['status'] = status;
    map['effectiveTime'] = effectiveTime;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['wearStatus'] = wearStatus;
    return map;
  }
}
