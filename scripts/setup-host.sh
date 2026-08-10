#!/bin/bash
# Enable X11 Forwarding on the Host PC

echo "Enabling X11Forwarding in /etc/ssh/sshd_config..."
sudo sed -i 's/^#X11Forwarding no/X11Forwarding yes/' /etc/ssh/sshd_config
sudo sed -i 's/^#X11Forwarding yes/X11Forwarding yes/' /etc/ssh/sshd_config

echo "Restarting SSH daemon..."
if command -v systemctl &> /dev/null; then
    sudo systemctl restart sshd || sudo systemctl restart ssh
else
    sudo service sshd restart || sudo service ssh restart
fi

echo "Done! The host is now ready to send windows over the network."
