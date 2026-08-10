# Cyberdeck X11 Bridge 🌉📱

A lightweight, hacker-friendly setup to run full desktop Linux applications (like Antigravity 2.0, Zed, VS Code, etc.) on an ARM64 Android device (Cyberdeck) using Termux and XFCE.

## 🚀 How it works

The Cyberdeck acts as a "Thin Client". All the heavy lifting, processing, and memory consumption happens on your main PC (the Host). The application's graphical interface is sent over your local Wi-Fi network to the Cyberdeck using **X11 Forwarding over SSH**.

This allows you to run applications that don't have native ARM64 builds (like some Electron apps) seamlessly on your mobile device, while also giving you full access to the Host's file system, projects, and environments!

## 🛠️ Prerequisites

### On the Host PC (Linux)
- OpenSSH Server (`sshd`)
- `xauth` installed
- The applications you want to stream installed locally

### On the Cyberdeck (Termux)
- Termux with `termux-x11` installed
- A desktop environment running (like XFCE4)
- OpenSSH client

## ⚙️ Installation

### 1. Configure the Host PC
Enable X11 Forwarding on your main PC by running the setup script (requires sudo). This allows your PC to send graphical windows over the network.
```bash
bash scripts/setup-host.sh
```

### 2. Configure the Cyberdeck
Run the client setup script on your Cyberdeck to generate the desktop shortcuts and connection scripts. Replace `<HOST_IP>` with your PC's local IP (e.g. 192.168.1.x) and `<HOST_USER>` with your PC's username.
```bash
bash scripts/setup-client.sh <HOST_IP> <HOST_USER>
```

### 3. SSH Keys (Optional but recommended)
To avoid typing your password every time you click the icon, generate an SSH key on your Cyberdeck and copy it to the host:
```bash
ssh-keygen -t ed25519
ssh-copy-id <HOST_USER>@<HOST_IP>
```

## 💡 The "Electron Trick"
Electron apps (like Antigravity or Discord) usually crash over X11 forwarding or refuse to open a new window if they are already running on the host. 
To fix this, our launchers automatically pass the following flags:
- `--no-sandbox --disable-dev-shm-usage` (Fixes X11 network crashes)
- `--user-data-dir=/tmp/remote-profile` (Forces a new independent instance instead of talking to the already running one)
- `sleep 86400` (Keeps the SSH terminal open so the tunnel isn't destroyed when the app backgrounds itself)

## 🎮 Usage
Just double click the generated shortcuts on your Cyberdeck's desktop! The terminal will stay open in the background to keep the X11 tunnel alive.
