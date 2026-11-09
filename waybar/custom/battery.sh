
#!/usr/bin/env bash

device="/org/freedesktop/UPower/devices/DisplayDevice"

print_status() {
    local info soc state rate profile mode sign

    info=$(upower -i "$device") || return
    soc=$(awk '/percentage:/ {gsub(/%/, "", $2); print $2}' <<< "$info")
    state=$(awk '/state:/ {print $2}' <<< "$info")
    rate=$(awk '/energy-rate:/ {print $2}' <<< "$info")
    profile=$(powerprofilesctl get 2>/dev/null || printf 'unknown')

    case "$profile" in
        power-saver) mode="󰌪" ;;
        balanced)    mode="󰗑" ;;
        performance) mode="" ;;
        *)           mode="" ;;
    esac

    case "$state" in
        charging)    sign="+" ;;
        discharging) sign="-" ;;
        *)           sign=" " ;;
    esac

    rate=$(printf "%.0f" "${rate:-0}")
    printf '{"text":"%s%% (%s %s%sW)","tooltip":"%s"}\n' \
        "$soc" "$mode" "$sign" "$rate" "$profile"
}

print_status

while IFS= read -r line; do
    [[ "$line" == signal\ * ]] && print_status
done < <(
    dbus-monitor --system \
        "type='signal',path='$device'" \
        "type='signal',path='/net/hadess/PowerProfiles'"
)
