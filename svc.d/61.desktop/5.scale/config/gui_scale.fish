# Fractional GUI scaling for WSLg, installed by svc.d/61.desktop/5.scale.
# WSLg's compositor stays at 1x so Windows never stretches a window (which blurs).
# Each toolkit renders natively at this scale instead.
set -l gui_scale 1.5

# Qt. The font DPI is pinned because Qt would otherwise also apply Xft.dpi,
# scaling text twice.
set -gx QT_SCALE_FACTOR $gui_scale
set -gx QT_FONT_DPI 96

# Chrome, Electron and GTK under X11 read Xft.dpi, where 96 is 100%.
# The X server forgets it whenever WSL restarts, so set it from every shell.
if set -q DISPLAY; and type -q xrdb
    echo "Xft.dpi: "(math -s0 "96 * $gui_scale") | timeout 2 xrdb -nocpp -merge - 2>/dev/null
end
true
