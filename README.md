# Flashy Conky Widget

A modern, flashy system monitor widget for Linux.

## 📦 Requirements
- `conky` (with Lua support)
- `curl`
- `jq` (for weather)

## 🚀 Installation

1. Open a terminal in this folder.
2. Run the installer:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```
3. Start Conky:
   ```bash
   conky
   ```

## ⚙️ Customization
- **Weather Location:** The widget auto-detects your location via IP.
- **Network Interface:** If WiFi doesn't show, edit `~/.conkyrc` and change `wlan0` to your interface name (find it with `ip link`).



## ⚙️ Preview
![alt text](image.png)