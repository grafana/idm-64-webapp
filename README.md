# IDM-64 Web Control Panel

Web-based control panel for the iDisplayMatrix 64 (IDM-64) LED display using the Web Bluetooth API.

## 🚀 Quick Start

```bash
./start-server.sh
```

Then open in Chrome: **http://localhost:8000**

## 📋 Requirements

- **Browser**: Chrome, Edge, or Opera (Web Bluetooth support)
- **Platform**: Windows 10+, macOS, Android, or ChromeOS
  - ⚠️ Linux requires `chrome://flags/#enable-experimental-web-platform-features`
  - ❌ iOS/Safari not supported
- **HTTPS**: Required (except for localhost)

## ✨ Features

### 💡 Display Controls
- Screen power (ON/OFF)
- Brightness adjustment (5-100%)
- Screen flip (180° rotation)
- Screen freeze

### 🖼️ Images
- Upload PNG, JPG, or GIF
- Auto-resize to 64x64 pixels
- Drag & drop support
- Live preview

### 📝 Text Display
- Custom text with color
- Adjustable font size
- Custom background color
- Renders as image for display

### 🎨 Drawing Tool
- 64x64 pixel canvas
- 8 color palette + custom colors
- Touch support for mobile
- Click/drag to draw

### ✨ Visual Effects
- Horizontal Rainbow
- Random Stars
- Color Rain
- Vertical Rainbow
- Diagonal patterns
- Random colors

### ⏰ Clocks & Timers
- **Clock**: 8 styles, custom colors, 12/24h format, optional date
- **Countdown**: Set minutes/seconds with start/pause/restart
- **Chronograph**: Stopwatch functionality

## 🔧 Protocol Details

**BLE Configuration:**
- Service UUID: `000000fa-0000-1000-8000-00805f9b34fb`
- Write UUID: `0000fa02-0000-1000-8000-00805f9b34fb`
- Read UUID: `0000fa03-0000-1000-8000-00805f9b34fb`
- Device name prefix: `IDM-`

**Based on reverse-engineered protocol from:**
https://github.com/derkalle4/python3-idotmatrix-library

## 📁 Files

- `index.html` - Main application (full-featured control panel)
- `discovery.html` - Simple discovery/debugging tool
- `discover-ble.py` - Python script to discover device services
- `start-server.sh` - Quick server startup script

## ⚠️ Known Limitations

- **Image/Drawing upload is slow** (~30-60 seconds for full 64x64 image)
  - Uses pixel-by-pixel transmission for reliability
  - Optimizations possible but not yet implemented
- GIF animation not supported (only first frame)

## 🐛 Troubleshooting

**"Web Bluetooth is not supported"**
- Use Chrome, Edge, or Opera
- Update to latest browser version
- On Linux: Enable experimental web platform features

**Can't find device**
- Ensure device is powered on
- Enable Bluetooth on your computer
- Try turning device off/on

**Connection fails**
- Close other apps connected to the device
- Restart browser
- Check device battery

**Slow upload**
- This is expected due to reliable pixel-by-pixel transmission
- Watch console (F12) for progress
- Consider using smaller images or text instead

## 🎨 Design

- Vertical sidebar navigation (collapses on mobile)
- Fully responsive design
- Touch-optimized for mobile devices
- Modern gradient UI

## 🔗 References

- [Web Bluetooth API](https://developer.chrome.com/docs/capabilities/bluetooth)
- [Python IDotMatrix Library](https://github.com/derkalle4/python3-idotmatrix-library)
- [Web Bluetooth Samples](https://googlechrome.github.io/samples/web-bluetooth/)

## 📄 License

This is a personal project for controlling the IDM-64 display. The protocol was reverse-engineered from the Python library linked above.

## 🙏 Credits

Protocol reverse-engineering credits:
- [derkalle4/python3-idotmatrix-library](https://github.com/derkalle4/python3-idotmatrix-library)
- Contributors: LordRippon, 8none1, inselberg
