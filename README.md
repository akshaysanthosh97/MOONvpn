# MOONvpn
MOONvpn: Minimalist VPN Client (Android & iOS Focus)
🌟 1. Overview
MOONvpn is a conceptual, modern, and highly minimalist Virtual Private Network (VPN) client application designed for Android and iOS mobile platforms.
The primary goal remains simplicity and clarity. The user interaction is focused on a single, high-contrast interface to manage the connection state, reinforcing the "set it and forget it" privacy model on mobile devices.
The design should reflect the "MOONvpn" name—clean, dark, high-contrast, and celestial.
🎨 2. UI/UX Principles for the Agent (Mobile First)
The design must be fully responsive and strictly adhere to the following principles:
| Principle | Description | Implementation Guide |
|---|---|---|
| Theme | Dark Mode/Space Theme (High contrast). | Use deep blues/blacks (#0f172a, #1e293b) for the background, accented by a bright, non-aggressive color (electric blue/white) for the active state. |
| Typography | Clean, modern sans-serif. Use large, readable fonts. | Text contrast must be extremely high. |
| Layout | Centered and Focused. | The main interaction element (the button/status area) must take up the majority of the visible screen area. Design for easy one-hand thumb tap access. |
| Logo Integration | The minimalist "MOONvpn" text logo should be displayed clearly at the top. |  |
⚙️ 3. Fictional Technical Data & Configuration
The app simulates connecting to a set of fictional servers using the OpenVPN protocol configuration (or similar, like WireGuard) structure.
A. Fictional Server Data Structure
The app will pull from a list of available servers.
| Key | Type | Example Value | Description |
|---|---|---|---|
| id | String | tokyo-001 | Unique server ID. |
| name | String | Tokyo - Fuji | User-facing server name. |
| ip_address | String | 103.1.25.14 | Fictional public IP for connection. |
| city | String | Tokyo, Japan | Server location for display. |
| latency_ms | Number | 75 | Simulated latency (for future features). |
Note for Agent: For the basic interface, we will assume a Default Server is always selected, with the id: default-moon-01 and name: Nearest Moon Relay.
B. Connection Protocol Details
The connection process simulates the use of a secure tunnel protocol:
| Detail | Value | Description |
|---|---|---|
| Protocol | OpenVPN (UDP) | Simulating a standard, fast VPN protocol. |
| Default Port | 1194 | The common OpenVPN UDP port. |
| DNS Primary | 10.8.0.1 | Fictional private DNS (assumed zero-logging). |
| Encryption | AES-256-GCM | A modern, strong encryption standard. |
🚀 4. Core Functionality (The State Machine)
The application's logic is defined by four main states, driven by the single, central toggle button.
| Current State | Button Text/Action | Status Display | Visual Color |
|---|---|---|---|
| DISCONNECTED | "CONNECT" | Status: Private Moon Relay Offline | Neutral Gray/White |
| CONNECTING | "Connecting..." (Disabled) | Status: Negotiating Key Exchange... | Pulsing Accent Blue |
| CONNECTED | "DISCONNECT" | Status: Connected to Nearest Moon Relay | Bright Teal/Green |
| DISCONNECTING | "Disconnecting..." (Disabled) | Status: Closing Tunnel... | Fading Accent Blue |
Note for Agent: The transition from CONNECTING to CONNECTED should simulate a network operation delay (e.g., 1.5 - 2 seconds) to feel realistic for a mobile app. The CONNECTED status must display the active server name (Nearest Moon Relay).
This blueprint defines the aesthetic and data model for the MOONvpn client interface.
