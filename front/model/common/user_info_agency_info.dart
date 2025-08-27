class UserInfoAgencyInfo {
  int? id;
  String? danaId;
  String? name;
  String? cover;
  String? masterId;
  int? createAt;
  int? members;
  String? countryIcon;
  bool? master;

  UserInfoAgencyInfo(
      {this.id,
        this.name,
        this.cover,
        this.masterId,
        this.createAt,
        this.members,
        this.countryIcon,
        this.danaId,
        this.master});

  UserInfoAgencyInfo.fromJson(Map<String, dynamic> json) {
    danaId = json['danaId'];
    id = json['id'];
    name = json['name'];
    cover = json['cover'];
    masterId = json['masterId'];
    createAt = json['createAt'];
    members = json['members'];
    countryIcon = json['countryIcon'];
    master = json['master'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['danaId'] = this.danaId;
    data['name'] = this.name;
    data['cover'] = this.cover;
    data['masterId'] = this.masterId;
    data['createAt'] = this.createAt;
    data['members'] = this.members;
    data['countryIcon'] = this.countryIcon;
    data['master'] = this.master;
    return data;
  }
}