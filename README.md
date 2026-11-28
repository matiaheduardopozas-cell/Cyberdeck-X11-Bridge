# Cyberdeck X11 Bridge

A lightweight setup to run desktop Linux applications (such as Zed, VS Code, or Antigravity) on an ARM64 Android Cyberdeck using Termux and XFCE.

## How it works

The Cyberdeck acts as a thin client while processing and memory stay on your host PC. Graphical windows are forwarded over local Wi-Fi using **X11 Forwarding over SSH**, allowing x86_64/Electron applications without native ARM64 builds to run while keeping direct access to the host filesystem.

## Prerequisites

### Host PC (Linux)
- OpenSSH Server (`sshd`)
- `xauth`
- Target desktop applications installed locally

### Cyberdeck (Termux)
- Termux with `termux-x11`
- A desktop environment (e.g., XFCE4)
- OpenSSH client

## Installation

### 1. Configure the Host PC
Enable X11 Forwarding on the host (requires `sudo`):
```bash
bash scripts/setup-host.sh
```

### 2. Configure the Cyberdeck
Generate desktop shortcuts and connection launchers (`<HOST_IP>` e.g. `192.168.1.x`):
```bash
bash scripts/setup-client.sh <HOST_IP> <HOST_USER>
```

### 3. SSH Keys (Recommended)
Set up passwordless authentication from the Cyberdeck to the host:
```bash
ssh-keygen -t ed25519
ssh-copy-id <HOST_USER>@<HOST_IP>
```

## Electron Flags

Electron apps can crash over X11 forwarding or attach to an existing host window. The generated launchers pass:
- `--no-sandbox --disable-dev-shm-usage` to prevent X11 network crashes
- `--user-data-dir=/tmp/remote-profile` to force an isolated instance
- `sleep 86400` to keep the SSH tunnel open when the app backgrounds

## Usage

Launch the generated desktop shortcuts on the Cyberdeck; keep the background terminal open to maintain the X11 tunnel.
