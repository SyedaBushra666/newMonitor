


class AppUsageRecord {
  final String appName;
  final Duration duration;
  String type;
  int sessions;

  AppUsageRecord({
    required this.type,
    required this.appName,
    required this.duration,
    required this.sessions,
  });
}
