class SearchHistoryEntity {
  //搜索游客uid
  static const String gusetUid = "109666666GuestID";

  List<SearchHistoryListEntity>? list;

  SearchHistoryEntity({
    this.list,
  });

  SearchHistoryEntity.fromJson(Map json)
      : list = (json['list'] as List?)
      ?.map((dynamic e) =>
      SearchHistoryListEntity.fromJson(e as Map<String, dynamic>))
      .toList();

  Map<String, dynamic> toJson() =>
      {'list': list?.map((e) => e.toJson()).toList()};
}

class SearchHistoryListEntity {
  final String? uid;
  List? searchKeys;

  SearchHistoryListEntity({
    this.uid,
    this.searchKeys,
  });

  SearchHistoryListEntity.fromJson(Map<String, dynamic> json)
      : uid = json['uid'] as String?,
        searchKeys = json['searchKeys'] as List?;

  Map<String, dynamic> toJson() => {'uid': uid, 'searchKeys': searchKeys};
}
