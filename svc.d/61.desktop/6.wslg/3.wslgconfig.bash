# Turns off the penguin on app icons, and makes title bars use the same cursor as
# apps (see 4.icons). Rounds fractional display scales to the nearest whole number
# (150% -> x2) instead of down. Applies after `wsl --shutdown`.
dest="$("$GR_ROOT/cmds/win-user-home")/.wslgconfig"
if [ -e "$dest" ] && ! cmp -s ./config/.wslgconfig "$dest"; then
    echo "$dest already exists and differs, merge ./config/.wslgconfig by hand"
else
    cp -f ./config/.wslgconfig "$dest"
fi
