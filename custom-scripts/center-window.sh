#!/bin/bash
# Centra la finestra attiva sul monitor in cui si trova

# Posizione e dimensione della finestra attiva: WINDOW, X, Y, WIDTH, HEIGHT
eval "$(xdotool getactivewindow getwindowgeometry --shell)"

# Centro della finestra
cx=$(( X + WIDTH / 2 ))
cy=$(( Y + HEIGHT / 2 ))

# Elenco dei monitor attivi: larghezza altezza x y
monitors=$(xrandr --listactivemonitors | awk 'NR>1 {
    split($3, a, /[x+]/); sub(/\/.*/, "", a[1]); sub(/\/.*/, "", a[2])
    print a[1], a[2], a[3], a[4] }')

# Di default il primo monitor, poi cerca quello che contiene la finestra
read -r mw mh mx my <<< "$(head -n1 <<< '$monitors')"
while read -r w h x y; do
    if (( cx >= x && cx < x + w && cy >= y && cy < y + h )); then
        mw=$w; mh=$h; mx=$x; my=$y
        break
    fi
done <<< "$monitors"

# Sposta la finestra al centro di quel monitor
xdotool windowmove "$WINDOW" $(( mx + (mw - WIDTH) / 2 )) $(( my + (mh - HEIGHT) / 2 ))

