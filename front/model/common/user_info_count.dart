import 'dart:math';

class UserInfoCount {
  int? visitor;
  int? fans;
  int? send;
  String? sendStr;
  int? recived;
  String? recivedStr;

  UserInfoCount({this.visitor, this.fans, this.send, this.recived});

  UserInfoCount.fromJson(Map<String, dynamic> json) {
    visitor = json['visitor'];
    fans = json['fans'];
    send = json['send'];
    if (send != null) {
      sendStr = parseCount(send!.toDouble());
    } else {
      sendStr = "0";
    }
    recived = json['recived'];
    if (recived != null) {
      recivedStr = parseCount(recived!.toDouble());
    } else {
      recivedStr = "0";
    }
  }

  String parseCount(double value) {
    String numStr;
    if (value <= 999) {
      numStr = value.toInt().toString();
    } else if (value <= 999999) {
      value = value / 1000;
      numStr = formatNum(value, 1);
      numStr = "${numStr}K";
    } else if (value <= 999999999) {
      value = value / 1000000;
      numStr = formatNum(value, 1);
      numStr = "${numStr}M";
    } else {
      value = value / 1000000;
      numStr = formatNum(value, 1);
      numStr = "${numStr}M+";
    }
    return numStr;
  }

  String formatNum(double num, int location) {
    if ((num.toString().length - num.toString().lastIndexOf(".") - 1) <
        location) {
      //小数点后有几位小数
      return num.toStringAsFixed(location)
          .substring(0, num.toString().lastIndexOf(".") + location + 1)
          .toString();
    } else {
      return num.toString()
          .substring(0, num.toString().lastIndexOf(".") + location + 1)
          .toString();
    }
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitor'] = this.visitor;
    data['fans'] = this.fans;
    data['send'] = this.send;
    data['recived'] = this.recived;
    return data;
  }
}