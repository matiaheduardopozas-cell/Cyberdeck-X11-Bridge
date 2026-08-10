#!/bin/bash
# Sets up the Cyberdeck (Termux) connections and desktop shortcuts

HOST_IP=$1
HOST_USER=$2

if [ -z "$HOST_IP" ] || [ -z "$HOST_USER" ]; then
    echo "Usage: ./setup-client.sh <HOST_IP> <HOST_USER>"
    exit 1
fi

echo "Creating launcher directories..."
mkdir -p ~/bin
mkdir -p ~/Desktop

# ---- Antigravity Launcher ----
cat << 'EOF' > ~/bin/run-antigravity-remote.sh
#!/bin/bash
export DISPLAY=:0
echo "Conectando al Host..."
# -Y enables Trusted X11 Forwarding
# -4 forces IPv4 to avoid loopback issues
ssh -4 -t -Y HOST_USER@HOST_IP "/usr/bin/antigravity --user-data-dir=/tmp/antigravity-remote --no-sandbox --disable-dev-shm-usage; echo 'Manteniendo el túnel X11 abierto...'; sleep 86400"
echo
read -p "Presiona Enter para cerrar..."
EOF

sed -i "s/HOST_USER/$HOST_USER/g" ~/bin/run-antigravity-remote.sh
sed -i "s/HOST_IP/$HOST_IP/g" ~/bin/run-antigravity-remote.sh
chmod +x ~/bin/run-antigravity-remote.sh

cat << 'EOF' > ~/Desktop/Antigravity-Remote.desktop
[Desktop Entry]
Version=1.0
Type=Application
Name=Antigravity 2.0
Comment=Remote X11 App
Exec=xfce4-terminal -e /data/data/com.termux/files/home/bin/run-antigravity-remote.sh
Icon=utilities-terminal
Terminal=false
Categories=Development;
EOF
chmod +x ~/Desktop/Antigravity-Remote.desktop

# ---- Zed Launcher ----
cat << 'EOF' > ~/bin/run-zed-remote.sh
#!/bin/bash
export DISPLAY=:0
echo "Conectando al Host..."
ssh -4 -t -Y HOST_USER@HOST_IP "env WAYLAND_DISPLAY= zeditor; echo 'Manteniendo el túnel X11 abierto...'; sleep 86400"
echo
read -p "Presiona Enter para cerrar..."
EOF

sed -i "s/HOST_USER/$HOST_USER/g" ~/bin/run-zed-remote.sh
sed -i "s/HOST_IP/$HOST_IP/g" ~/bin/run-zed-remote.sh
chmod +x ~/bin/run-zed-remote.sh

cat << 'EOF' > ~/Desktop/Zed-Remote.desktop
[Desktop Entry]
Version=1.0
Type=Application
Name=Zed
Comment=Zed Code Editor (Remote)
Exec=xfce4-terminal -e /data/data/com.termux/files/home/bin/run-zed-remote.sh
Icon=utilities-terminal
Terminal=false
Categories=Development;
EOF
chmod +x ~/Desktop/Zed-Remote.desktop

echo "Done! Check your Cyberdeck desktop."
