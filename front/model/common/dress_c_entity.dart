import 'package:encounter/model/common/dress_entity.dart';

enum DressCategory {
  welcome,
  header,
  messageBubble,
}

class DressCEntity {
  final DressCategory category;
  final DressType dressType;

  const DressCEntity({required this.category, required this.dressType});
}
