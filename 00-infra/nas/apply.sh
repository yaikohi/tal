#!/usr/bin/env bash
set -euo pipefail
NAS="${NAS:-root@192.168.10.6}"
cd "$(dirname "$0")"
ssh "$NAS" 'nft -c -f -' < vlan20-storage.nft
scp vlan20-storage.nft "$NAS:/etc/network/vlan20-storage.nft"
scp vlan20-storage "$NAS:/etc/network/interfaces.d/vlan20-storage"
ssh "$NAS" 'ifreload -a && ip -br addr show vmbr0.20 && ip rule && nft list table inet vlan20_storage'
