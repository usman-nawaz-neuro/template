/// Timeout presets, one Dio client each. Never use `null` timeouts: a stalled
/// upload would then hang forever.
enum NetworkProfile {
  standard(
    connectTimeout: Duration(seconds: 15),
    receiveTimeout: Duration(seconds: 15),
    sendTimeout: Duration(seconds: 15),
  ),

  /// Uploads, downloads and long polls.
  longRunning(
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(minutes: 5),
    sendTimeout: Duration(minutes: 5),
  );

  const NetworkProfile({
    required this.connectTimeout,
    required this.receiveTimeout,
    required this.sendTimeout,
  });

  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;

  String? get instanceName => this == NetworkProfile.standard ? null : name;
}
