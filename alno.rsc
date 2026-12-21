# 2026-12-21 13:55:10 by RouterOS 7.22
# software id = EX2J-C71K
#
# model = RB941-2nD
# serial number = HHE0AA4HZSX
/interface wireless
set [ find default-name=wlan1 ] ssid=MikroTik
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=pool-lan ranges=192.168.10.10-192.168.10.14
add name=dhcp_pool1 ranges=192.168.10.2-192.168.10.14
/ip dhcp-server
add address-pool=pool-lan interface=ether2 name=dhcp-lan
add address-pool=dhcp_pool1 disabled=yes interface=ether2 lease-time=10m \
    name=dhcp1 relay=192.168.10.1
/ip address
add address=192.168.10.1/28 interface=ether2 network=192.168.10.0
/ip arp
add address=192.168.10.10 interface=ether2 mac-address=08:2E:5F:24:CA:EC
/ip dhcp-client
add interface=ether1 name=client1
/ip dhcp-server lease
add address=192.168.10.10 mac-address=08:2E:5F:24:CA:EC server=dhcp-lan
/ip dhcp-server network
add address=192.168.10.0/28 dns-server=8.8.8.8 gateway=192.168.10.1
/ip dns
set allow-remote-requests=yes
/ip firewall filter
add action=drop chain=input in-interface=ether2 protocol=icmp
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
/system clock
set time-zone-name=Asia/Jakarta
/system identity
set name="ALNO SANDI S"
