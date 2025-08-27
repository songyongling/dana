import 'package:encrypt/encrypt.dart';

import 'mine_spend_all_entity.dart';

class MineCoinDetailsEntity {
  final DateTime dateTime;
  List<RetList> list;

  MineCoinDetailsEntity({
    Key? key,
    required this.dateTime,
    required this.list,
  });
}
