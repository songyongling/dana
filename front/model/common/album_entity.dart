/// imgUrl : {"maxCount":6,"uid":"104","imgUrl":"http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/fa3fe4be-a552-44e9-ae07-c44d19aa3c3csome_file.jpg?Expires=185544306662491&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=ZBp9rIejLgqQyikd62UX%2Biyr6NQ%3D,http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/1a09ea82-4fea-4405-8936-3111c0d9ec82some_file.jpg?Expires=185544306662491&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=DGpUar611Z8%2FCBmt%2BnltEoQ3eqo%3D,http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/6c60360d-6894-40c2-9208-71db7f4dc66fsome_file.jpg?Expires=185544306662492&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=CopJWzM%2BndioRCkgFEADIjkguas%3D","createdAt":0,"updatedAt":0}
/// uid : "104"

class AlbumEntity {
  AlbumEntity({
    this.imgUrl,
    this.uid,
  });

  AlbumEntity.fromJson(dynamic json) {
    imgUrl = json['imgUrl'] != null ? ImgUrl.fromJson(json['imgUrl']) : null;
    uid = json['uid'];
  }
  ImgUrl? imgUrl;
  String? uid;
  AlbumEntity copyWith({
    ImgUrl? imgUrl,
    String? uid,
  }) =>
      AlbumEntity(
        imgUrl: imgUrl ?? this.imgUrl,
        uid: uid ?? this.uid,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (imgUrl != null) {
      map['imgUrl'] = imgUrl?.toJson();
    }
    map['uid'] = uid;
    return map;
  }
}

/// maxCount : 6
/// uid : "104"
/// imgUrl : "http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/fa3fe4be-a552-44e9-ae07-c44d19aa3c3csome_file.jpg?Expires=185544306662491&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=ZBp9rIejLgqQyikd62UX%2Biyr6NQ%3D,http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/1a09ea82-4fea-4405-8936-3111c0d9ec82some_file.jpg?Expires=185544306662491&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=DGpUar611Z8%2FCBmt%2BnltEoQ3eqo%3D,http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/6c60360d-6894-40c2-9208-71db7f4dc66fsome_file.jpg?Expires=185544306662492&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=CopJWzM%2BndioRCkgFEADIjkguas%3D"
/// createdAt : 0
/// updatedAt : 0

class ImgUrl {
  ImgUrl({
    this.maxCount,
    this.uid,
    this.imgUrl,
    this.createdAt,
    this.updatedAt,
  });

  ImgUrl.fromJson(dynamic json) {
    maxCount = json['maxCount'];
    uid = json['uid'];
    imgUrl = json['imgUrl'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
  num? maxCount;
  String? uid;
  String? imgUrl;
  num? createdAt;
  num? updatedAt;
  ImgUrl copyWith({
    num? maxCount,
    String? uid,
    String? imgUrl,
    num? createdAt,
    num? updatedAt,
  }) =>
      ImgUrl(
        maxCount: maxCount ?? this.maxCount,
        uid: uid ?? this.uid,
        imgUrl: imgUrl ?? this.imgUrl,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['maxCount'] = maxCount;
    map['uid'] = uid;
    map['imgUrl'] = imgUrl;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }
}
