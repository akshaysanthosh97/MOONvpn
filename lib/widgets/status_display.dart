import 'package:flutter/material.dart';
import '../models/vpn_state.dart';
import '../utils/constants.dart';

class StatusDisplay extends StatelessWidget {
  final VpnConnectionState state;
  final String? serverName;

  const StatusDisplay({
    Key? key,
    required this.state,
    this.serverName,
  }) : super(key: key);

  String _getStatusText() {
    switch (state) {
      case VpnConnectionState.disconnected:
        return 'Status: Private Moon Relay Offline';
      case VpnConnectionState.connecting:
        return 'Status: Negotiating Key Exchange...';
      case VpnConnectionState.connected:
        return 'Status: Connected to $serverName';
      case VpnConnectionState.disconnecting:
        return 'Status: Closing Tunnel...';
    }
  }

  Color _getStatusColor() {
    switch (state) {
      case VpnConnectionState.disconnected:
        return AppColors.textGray;
      case VpnConnectionState.connecting:
        return AppColors.accentBlue;
      case VpnConnectionState.connected:
        return AppColors.accentCyan;
      case VpnConnectionState.disconnecting:
        return AppColors.accentBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _getStatusText(),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: AppDimensions.mediumText,
        color: _getStatusColor(),
      ),
    );
  }
}
