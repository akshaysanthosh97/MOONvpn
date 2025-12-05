class Server {
  final String id;
  final String name;
  final String ipAddress;
  final String city;
  final int latencyMs;

  Server({
    required this.id,
    required this.name,
    required this.ipAddress,
    required this.city,
    required this.latencyMs,
  });
}
