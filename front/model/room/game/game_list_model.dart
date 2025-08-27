class GameListModel {
  GameListModel({
      this.id, 
      this.gameId, 
      this.gamePlatform, 
      this.gameName, 
      this.gameIcon, 
      this.gameLink, 
      this.scale, 
      this.seq,});

  GameListModel.fromJson(dynamic json) {
    id = json['id'];
    gameId = json['gameId'];
    gamePlatform = json['gamePlatform'];
    gameName = json['gameName'];
    gameIcon = json['gameIcon'];
    gameLink = json['gameLink'];
    scale = json['scale'];
    seq = json['seq'];
  }
  int? id;
  String? gameId;
  String? gamePlatform;
  String? gameName;
  String? gameIcon;
  String? gameLink;
  String? scale;
  int? seq;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['gameId'] = gameId;
    map['gamePlatform'] = gamePlatform;
    map['gameName'] = gameName;
    map['gameIcon'] = gameIcon;
    map['gameLink'] = gameLink;
    map['scale'] = scale;
    map['seq'] = seq;
    return map;
  }

  static List<GameListModel> fromJsonArray(List<dynamic> data) {
    List<GameListModel> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel = GameListModel.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }
}