#!/usr/bin/env bash
# Power menu via fuzzel (falls back to wofi)

menu() {
    if command -v fuzzel >/dev/null; then
        fuzzel --dmenu --prompt "$1 " --lines "${2:-5}" --width 24
    else
        wofi --dmenu --prompt "$1"
    fi
}

confirm() {
    [ "$(printf 'No\nYes\n' | menu "$1?" 2)" = "Yes" ]
}

choice=$(printf '%s\n' "Lock" "Logout" "Suspend" "Reboot" "nf-iec-power" | menu "Power:") || exit 0

case "$choice" in
    Lock)     swaylock -f ;;
    Logout)   confirm "Logout"   && swaymsg exit ;;
    Suspend)  systemctl suspend ;;
    Reboot)   confirm "Reboot"   && systemctl reboot ;;
    Shutdown) confirm "Shutdown" && systemctl poweroff ;;
esac
