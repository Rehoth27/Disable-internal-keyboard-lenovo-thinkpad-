#!/bin/bash
# -------------------------------------------------
# Toggle built-in laptop keyboard (Wayland-safe)
# System: Arch Linux
# Device: AT Translated Set 2 keyboard
# -------------------------------------------------

KEYBOARD_NAME="AT Translated Set 2 keyboard" #cat /proc/bus/input/devices 

RULE="/etc/udev/rules.d/99-disable-internal-keyboard.rules"

disable_keyboard() {
    sudo tee "$RULE" > /dev/null <<EOF
ACTION=="add|change", SUBSYSTEM=="input", ATTRS{name}=="$KEYBOARD_NAME", ENV{LIBINPUT_IGNORE_DEVICE}="1"
EOF

    sudo udevadm control --reload-rules
    sudo udevadm trigger
    notify-send "Keyboard Disabled" "Built-in keyboard OFF"
}

enable_keyboard() {
    sudo rm -f "$RULE"
    sudo udevadm control --reload-rules
    sudo udevadm trigger
    notify-send "Keyboard Enabled" "Built-in keyboard ON"
}

if [ -f "$RULE" ]; then
    enable_keyboard
else
    disable_keyboard
fi

#reboot pc to make changes (this is a kernel level limitation as the internal keyboard is connected  or detected at boot)


