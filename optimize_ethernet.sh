#!/bin/bash

# Detect network interfaces
echo "Detecting network interfaces..."
ip link
read -p "Enter your USB-Ethernet interface name (e.g., enxXXXX): " iface

# Check ethtool availability
if ! command -v ethtool &> /dev/null
then
    echo "Installing ethtool..."
    sudo dnf install ethtool -y
fi

# Enable full-duplex and auto-negotiation
echo "Setting full-duplex and auto-negotiation..."
sudo ethtool -s $iface duplex full autoneg on

# Disable power saving
echo "Disabling power saving..."
sudo ethtool -s $iface wol d

# Enable TCP BBR congestion control
echo "Enabling TCP BBR..."
sudo modprobe tcp_bbr
sudo sysctl -w net.ipv4.tcp_congestion_control=bbr
sudo sysctl -w net.core.default_qdisc=fq

# Make BBR permanent
grep -q "tcp_congestion_control" /etc/sysctl.conf || echo "net.ipv4.tcp_congestion_control = bbr" | sudo tee -a /etc/sysctl.conf
grep -q "default_qdisc" /etc/sysctl.conf || echo "net.core.default_qdisc = fq" | sudo tee -a /etc/sysctl.conf

# Set fast DNS (Cloudflare)
read -p "Enter your network connection name (use 'nmcli con show' to check): " conn
echo "Setting DNS to Cloudflare..."
sudo nmcli con mod "$conn" ipv4.dns "1.1.1.1 1.0.0.1"
sudo nmcli con up "$conn"

echo "Optimization complete! Test your connection speed."
