# IDM-64 Web Control Panel (Grafana IDM Display)

No app, all in browser. Web-based control panel for the iDisplayMatrix 64 (IDM-64) LED display using the Web Bluetooth API.

## 🚀 Quick Start

### Option 1: Use the Deployed Version (Easiest)
Just visit the GitHub Pages site - no installation needed! Works directly in your browser.

### Option 2: Run Locally
Clone this repository and run:
```bash
./start-server.sh
```
Then open http://localhost:8000 in Chrome.

## 📋 Requirements

- **Browser**: Chrome, Edge, or Opera (Web Bluetooth support)
- **Platform**: Windows 10+, macOS, Android, or ChromeOS
  - ⚠️ Linux requires `chrome://flags/#enable-experimental-web-platform-features`
  - ❌ iOS and Safari not supported

## Known Limitations and future ideas

- GIF animation not supported (only first frame is displayed)
- Text display

## Credits & references

Protocol reverse-engineering credits:
- [derkalle4/python3-idotmatrix-library](https://github.com/derkalle4/python3-idotmatrix-library)
- [8non1/idotmatrix](https://github.com/8none1/idotmatrix)

## 💻 Local Development

You need to start a server, the Bluetooth API only works in `https` or `http://localhost` context. Use this script to start a server:

```bash
./start-server.sh
```

Then open in Chrome: **http://localhost:8000**

## 🌐 Deployment

This project is ready to deploy to GitHub Pages. See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed instructions.

**Quick steps:**
1. Push to GitHub
2. Enable GitHub Pages in repository Settings
3. Select `main` branch and `/ (root)` folder
4. Access your site at `https://<username>.github.io/<repo-name>/`