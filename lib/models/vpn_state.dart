enum VpnConnectionState { disconnected, connecting, connected, disconnecting }

class VpnStatus {
  final VpnConnectionState state;
  final String? selectedServerName;

  VpnStatus({
    required this.state,
    this.selectedServerName,
  });
}
