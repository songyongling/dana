class RoomPropertyEntity {
  RoomPropertyEntity({
      this.roomNotice, 
      this.welcomeContent, 
      this.welcomeMsg,
      this.password,
    this.seat_layout,
    this.poster,});

  RoomPropertyEntity.fromJson(dynamic json) {
    roomNotice = json['room_notice'];
    welcomeContent = json['welcome_content'];
    welcomeMsg = json['welcome_msg'];
    poster = json['poster'];
    password = json['password'];
    seat_layout = json['seat_layout'];
  }
  String? roomNotice;
  String? welcomeContent;
  String? welcomeMsg;
  String? poster;
  String? password;
  String? seat_layout;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['room_notice'] = roomNotice;
    map['welcome_content'] = welcomeContent;
    map['welcome_msg'] = welcomeMsg;
    map['poster'] = poster;
    map['password'] = password;
    map['seat_layout'] = seat_layout;
    return map;
  }

}