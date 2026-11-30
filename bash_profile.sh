#
# ~/.bash_profile
#

# Si existe ~/.bashrc, lo carga
[[ -f ~/.bashrc ]] && . ~/.bashrc

# Si no hay sesión Wayland y estás en tty1, arranca Hyprland
if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec start-hyprland
fi
