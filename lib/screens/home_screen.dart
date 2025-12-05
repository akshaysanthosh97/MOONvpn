import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vpn_provider.dart';
import '../widgets/logo.dart';
import '../widgets/status_display.dart';
import '../widgets/connection_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 60),
            const Logo(),
            const Spacer(),
            Consumer<VpnProvider>(
              builder: (_, vpnProvider, __) => StatusDisplay(
                state: vpnProvider.state,
                serverName: vpnProvider.selectedServer?.name,
              ),
            ),
            const SizedBox(height: 60),
            const ConnectionButton(),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
