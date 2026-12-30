#!/data/data/com.termux/files/usr/bin/bash

VERSION="1.0.1"
CYAN='\033[1;36m'
GREEN='\033[1;32m'
RED='\033[1;31m'
RESET='\033[0m'

pause() {
    echo
    read -rp "Press ENTER to continue..."
}

gateway() {
    ip route show default 2>/dev/null |
    awk 'NR==1 {print $3}'
}

local_ip() {
    ip route get 1.1.1.1 2>/dev/null |
    awk '{for(i=1;i<=NF;i++) if($i=="src") print $(i+1); exit}'
}

header() {
    clear
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════╗"
    echo "║      RAFIM WIFI INSPECTOR PRO        ║"
    echo "║          VERSION $VERSION               ║"
    echo "╚══════════════════════════════════════╝"
    echo -e "${RESET}"
}

wifi_info() {
    header
    echo "WIFI / NETWORK INFORMATION"
    echo "--------------------------------------"
    echo "Local IP: $(local_ip)"
    echo "Gateway: $(gateway)"
    echo "DNS 1: $(getprop net.dns1)"
    echo "DNS 2: $(getprop net.dns2)"
    echo
    echo "Network interfaces:"
    ip -br addr
    echo
    echo "Note: SSID access depends on Android permissions."
    pause
}

devices() {
    header
    echo "KNOWN NETWORK DEVICES"
    echo "--------------------------------------"
    ip neigh show
    echo
    echo "This is Android's neighbor cache, not a"
    echo "complete list of connected router devices."
    echo "Check your router dashboard for the full list."
    pause
}

ip_info() {
    header
    echo "LOCAL IP: $(local_ip)"
    echo "GATEWAY: $(gateway)"
    echo
    ip addr show
    pause
}

dns_check() {
    header
    echo "DNS INFORMATION"
    echo "--------------------------------------"
    echo "DNS 1: $(getprop net.dns1)"
    echo "DNS 2: $(getprop net.dns2)"
    echo
    if command -v nslookup >/dev/null 2>&1; then
        nslookup example.com
    else
        echo "Installing DNS utility is optional:"
        echo "pkg install dnsutils"
    fi
    pause
}

ping_test() {
    header
    GW="$(gateway)"
    echo "GATEWAY PING"
    if [ -n "$GW" ]; then
        ping -c 4 -W 3 "$GW"
    else
        echo "Gateway not found."
    fi
    echo
    echo "INTERNET PING"
    ping -c 4 -W 3 1.1.1.1
    pause
}

health() {
    header
    echo "NETWORK HEALTH"
    echo "--------------------------------------"

    GW="$(gateway)"

    if [ -n "$GW" ] && ping -c 2 -W 3 "$GW" >/dev/null 2>&1; then
        echo -e "${GREEN}Gateway: ONLINE${RESET}"
    else
        echo -e "${RED}Gateway: UNAVAILABLE${RESET}"
    fi

    if curl -fsSI --max-time 10 https://example.com >/dev/null 2>&1; then
        echo -e "${GREEN}Internet: ONLINE${RESET}"
    else
        echo -e "${RED}Internet: OFFLINE${RESET}"
    fi
    pause
}

security() {
    header
    echo "WIFI SECURITY CHECKLIST"
    echo "--------------------------------------"
    echo "[ ] WPA3 or WPA2-AES enabled"
    echo "[ ] Strong unique WiFi password"
    echo "[ ] WPS disabled if not needed"
    echo "[ ] Router firmware updated"
    echo "[ ] Default admin password changed"
    echo "[ ] Unknown devices reviewed"
    echo "[ ] Guest network configured"
    echo
    echo "Manual checklist; no wireless cracking or"
    echo "encryption bypass is performed."
    pause
}

router() {
    header
    GW="$(gateway)"
    echo "ROUTER GATEWAY: $GW"
    if [ -n "$GW" ]; then
        echo "Admin page: http://$GW"
        echo "Open this address in your browser."
    else
        echo "Gateway unavailable."
    fi
    pause
}

report() {
    FILE="$HOME/wifi-network-report.txt"

    {
        echo "RAFIM WIFI INSPECTOR PRO"
        echo "Date: $(date)"
        echo "Local IP: $(local_ip)"
        echo "Gateway: $(gateway)"
        echo "DNS 1: $(getprop net.dns1)"
        echo "DNS 2: $(getprop net.dns2)"
        echo
        echo "Interfaces:"
        ip -br addr
        echo
        echo "Known neighbors:"
        ip neigh show
    } > "$FILE"

    header
    echo -e "${GREEN}Report created!${RESET}"
    echo "$FILE"
    pause
}

main() {
    while true; do
        header
        echo "[01] WiFi Information"
        echo "[02] Connected Device Information"
        echo "[03] WiFi Security Checker"
        echo "[04] Local IP Information"
        echo "[05] Gateway Information"
        echo "[06] DNS Checker"
        echo "[07] Internet Ping Test"
        echo "[08] Network Health Check"
        echo "[09] Router Security Guide"
        echo "[10] Network Report"
        echo "[00] Exit"
        echo "--------------------------------------"

        read -rp "Select Option: " choice

        case "$choice" in
            1|01) wifi_info ;;
            2|02) devices ;;
            3|03|9|09) security ;;
            4|04) ip_info ;;
            5|05) router ;;
            6|06) dns_check ;;
            7|07) ping_test ;;
            8|08) health ;;
            10) report ;;
            0|00) exit 0 ;;
            *) echo "Invalid option"; sleep 1 ;;
        esac
    done
}

main
