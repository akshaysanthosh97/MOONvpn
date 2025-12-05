import 'package:flutter/material.dart';
import '../models/server.dart';
import '../models/vpn_state.dart';

class VpnProvider extends ChangeNotifier {
  VpnConnectionState _state = VpnConnectionState.disconnected;
  Server? _selectedServer;

  final List<Server> servers = [
    Server(
      id: 'tokyo-001',
      name: 'Tokyo - Fuji',
      ipAddress: '103.1.25.14',
      city: 'Tokyo, Japan',
      latencyMs: 75,
    ),
    Server(
      id: 'ny-001',
      name: 'New York - Liberty',
      ipAddress: '45.92.108.44',
      city: 'New York, USA',
      latencyMs: 45,
    ),
    Server(
      id: 'london-001',
      name: 'London - Big Ben',
      ipAddress: '185.232.64.122',
      city: 'London, UK',
      latencyMs: 55,
    ),
  ];

  VpnConnectionState get state => _state;
  Server? get selectedServer => _selectedServer;

  Future<void> toggleConnection() async {
    if (_state == VpnConnectionState.disconnected) {
      _state = VpnConnectionState.connecting;
      _selectedServer = servers.first;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 2));

      _state = VpnConnectionState.connected;
      notifyListeners();
    } else if (_state == VpnConnectionState.connected) {
      _state = VpnConnectionState.disconnecting;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

      _state = VpnConnectionState.disconnected;
      _selectedServer = null;
      notifyListeners();
    }
  }
}
