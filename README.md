# MOONvpn
MOONvpn: Minimalist VPN Client (Cross-Platform with Flutter)

🌟 1. Overview
MOONvpn is a conceptual, modern, and highly minimalist Virtual Private Network (VPN) client application designed for both Android and iOS platforms using Flutter.  
The app focuses on simplicity and clarity, providing a single, high-contrast interface to manage the connection state. It reinforces the "set it and forget it" privacy model for mobile devices.  
The design reflects the "MOONvpn" name—clean, dark, high-contrast, and celestial.

🎨 2. UI/UX Principles
The design adheres to the following principles:
| Principle      | Description                                                                 | Implementation Guide                                                                 |
|----------------|-----------------------------------------------------------------------------|-------------------------------------------------------------------------------------|
| **Theme**      | Dark Mode/Space Theme (High contrast).                                      | Use deep blues/blacks (#0f172a, #1e293b) for the background, accented by electric blue/white. |
| **Typography** | Clean, modern sans-serif. Use large, readable fonts.                       | Ensure extremely high text contrast.                                               |
| **Layout**     | Centered and Focused.                                                      | The main interaction element (button/status area) takes up most of the screen.     |
| **Logo**       | The minimalist "MOONvpn" text logo is displayed clearly at the top.        |                                                                                     |

⚙️ 3. Technical Details
The app simulates connecting to fictional servers using the OpenVPN protocol configuration (or similar, like WireGuard).

# project structure for MOONvpn:
moonvpn
├── lib
│   ├── main.dart
│   ├── models
│   │   ├── server.dart
│   │   └── vpn_state.dart
│   ├── providers
│   │   └── vpn_provider.dart
│   ├── screens
│   │   └── home_screen.dart
│   ├── widgets
│   │   ├── connection_button.dart
│   │   ├── status_display.dart
│   │   └── logo.dart
│   └── utils
│       └── constants.dart
├── assets
│   └── fonts
├── pubspec.yaml
└── README.mdname: moonvpn
description: Minimalist VPN Client with Flutter
publish_to: 'none'

version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0
  google_fonts: ^5.0.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/    name: moonvpn
    description: Minimalist VPN Client with Flutter
    publish_to: 'none'
    
    version: 1.0.0+1
    
    environment:
      sdk: '>=3.0.0 <4.0.0'
    
    dependencies:
      flutter:
        sdk: flutter
      provider: ^6.0.0
      google_fonts: ^5.0.0
    
    dev_dependencies:
      flutter_test:
        sdk: flutter
      flutter_lints: ^2.0.0
    
    flutter:
      uses-material-design: true
      assets:
        - assets/

### A. Fictional Server Data Structure
The app pulls from a list of fictional servers:
| Key          | Type   | Example Value   | Description                          |
|--------------|--------|-----------------|--------------------------------------|
| `id`         | String | `tokyo-001`     | Unique server ID.                    |
| `name`       | String | `Tokyo - Fuji`  | User-facing server name.             |
| `ip_address` | String | `103.1.25.14`   | Fictional public IP for connection.  |
| `city`       | String | `Tokyo, Japan`  | Server location for display.         |
| `latency_ms` | Number | `75`            | Simulated latency (for future use).  |

### B. Connection Protocol Details
| Detail         | Value          | Description                              |
|----------------|----------------|------------------------------------------|
| **Protocol**   | OpenVPN (UDP)  | Simulates a standard, fast VPN protocol. |
| **Default Port** | `1194`       | Common OpenVPN UDP port.                 |
| **DNS Primary** | `10.8.0.1`    | Fictional private DNS (zero-logging).    |
| **Encryption** | AES-256-GCM    | Modern, strong encryption standard.      |

🚀 4. Core Functionality (State Machine)
The app's logic is defined by four main states, driven by a central toggle button:
| Current State   | Button Text/Action | Status Display                       | Visual Color         |
|-----------------|--------------------|--------------------------------------|----------------------|
| **DISCONNECTED** | "CONNECT"         | Status: Private Moon Relay Offline   | Neutral Gray/White   |
| **CONNECTING**   | "Connecting..."   | Status: Negotiating Key Exchange...  | Pulsing Accent Blue  |
| **CONNECTED**    | "DISCONNECT"      | Status: Connected to Nearest Moon Relay | Bright Teal/Green |
| **DISCONNECTING**| "Disconnecting..."| Status: Closing Tunnel...            | Fading Accent Blue   |

⏳ The transition from `CONNECTING` to `CONNECTED` simulates a delay (1.5 - 2 seconds) for realism. The `CONNECTED` status displays the active server name (e.g., "Nearest Moon Relay").

📱 5. Getting Started
### Prerequisites
- Flutter SDK installed ([Flutter Installation Guide](https://flutter.dev/docs/get-started/install))
- Android Studio or Xcode for platform-specific builds.

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/your-repo/moonvpn.git
   cd moonvpn
   Install dependencies:
2. Install dependencies:
   ```bash
   flutter pub get
3. Install dependencies:
   ```bash
   flutter run


# Supported Platforms
    Android
    iOS

6. License This project is licensed under the MIT License. See the LICENSE file for details. ```