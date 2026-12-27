# Temporary solution, I guess :)

active=$(gdctl show | sed -n '/^Logical monitors:/,$p')

if [[ $active == *HDMI-2* ]]; then
  # Normal mode (2 monitors)
  gdctl set \
    --logical-monitor --scale 1 --monitor DP-3 --mode 1920x1200@59.950 \
      --transform 90 --x 0 --y 0 \
    --logical-monitor --primary --scale 1 --monitor DP-2 --mode 1920x1080@239.760 \
      --x 1200 --y 447
else
  # TV only
  gdctl set \
    --logical-monitor --primary --scale 2 --monitor HDMI-2 --mode 3840x2160@60.000
fi
