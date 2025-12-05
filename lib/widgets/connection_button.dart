import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vpn_provider.dart';
import '../models/vpn_state.dart';
import '../utils/constants.dart';

class ConnectionButton extends StatelessWidget {
  const ConnectionButton({Key? key}) : super(key: key);

  String _getButtonText(VpnConnectionState state) {
    switch (state) {
      case VpnConnectionState.disconnected:
        return 'CONNECT';
      case VpnConnectionState.connecting:
        return 'Connecting...';
      case VpnConnectionState.connected:
        return 'DISCONNECT';
      case VpnConnectionState.disconnecting:
        return 'Disconnecting...';
    }
  }

  Color _getButtonColor(VpnConnectionState state) {
    switch (state) {
      case VpnConnectionState.disconnected:
        return AppColors.accentBlue;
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
    return Consumer<VpnProvider>(
      builder: (context, vpnProvider, _) {
        return ElevatedButton(
          onPressed: vpnProvider.toggleConnection,
          style: ElevatedButton.styleFrom(
            backgroundColor: _getButtonColor(vpnProvider.state),
            padding: const EdgeInsets.symmetric(
              horizontal: 80,
              vertical: 20,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
            ),
          ),
          child: Text(
            _getButtonText(vpnProvider.state),
            style: const TextStyle(
              fontSize: AppDimensions.largeText,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBg,
              letterSpacing: 1.5,
            ),
          ),
        );
      },
    );
  }
}
