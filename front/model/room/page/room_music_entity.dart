class RoomMusicEntity {
  int id;
  final String path;
  String? artist;
  int? duration;
  String? title;

  RoomMusicEntity({
    required this.id,
    required this.path,
    this.artist,
    this.duration,
    this.title

  });

  static RoomMusicEntity fromJson(Map map) {
    return RoomMusicEntity(
      id: map["id"],
      path: map["path"],
      artist: map["artist"],
      duration: map["duration"],
      title: map["title"],
    );
  }

  Map toJson() {
    return {
      "id": id,
      "path": path,
      "artist": artist,
      "duration": duration,
      "title": title

    };
  }

  String caculateDurationTime(int duration) {
    var durationSec = duration / 1000;
    var minutes = durationSec ~/ 60;
    var seconds = durationSec % 60;
    String minuteStr = minutes < 10 ? "0$minutes" : "$minutes";
    String secondStr = seconds < 10 ? "0$seconds" : "$seconds";
    return "$minuteStr:$secondStr";
  }

  String timeToMilliseconds(String timeString) {
    // 定义小时、分钟和秒的分割符
    final List<String> parts = timeString.split(':');
    // 检查输入格式是否正确
    if (parts.length != 3) {
      throw FormatException('Time string must be in the format HH:MM:SS.');
    }
    // 将字符串部分转换为整数
    int hours = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);
    int seconds = int.parse(parts[2]);

    // 计算总毫秒数
    int totalMilliseconds = (hours * 3600 + minutes * 60 + seconds) * 1000;

    return totalMilliseconds.toString();
  }

}
