class UserNumModel {
  UserNumModel({
      this.concern, 
      this.fans, 
      this.visitor, 
      this.friends, 
      this.addConcern, 
      this.addFans, 
      this.addVisitor, 
      this.addFriends,});

  UserNumModel.fromJson(dynamic json) {
    concern = json['concern'];
    fans = json['fans'];
    visitor = json['visitor'];
    friends = json['friends'];
    addConcern = json['addConcern'];
    addFans = json['addFans'];
    addVisitor = json['addVisitor'];
    addFriends = json['addFriends'];
  }
  num? concern;
  num? fans;
  num? visitor;
  num? friends;
  num? addConcern;
  num? addFans;
  num? addVisitor;
  num? addFriends;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['concern'] = concern;
    map['fans'] = fans;
    map['visitor'] = visitor;
    map['friends'] = friends;
    map['addConcern'] = addConcern;
    map['addFans'] = addFans;
    map['addVisitor'] = addVisitor;
    map['addFriends'] = addFriends;
    return map;
  }

  num getAllCount(){
    return (addFans ?? 0) + (addVisitor ?? 0) + (addFriends ?? 0);
  }

}