# to enable fvwm logging on obsd:
	# be sure to put the following line in /etc/syslog.conf:
	# local0.info /var/log/fvwmlog
	# and a coresponding line in /etc/newsyslog.conf
	# and to touch /var/log/fvwmlog, and to rcctl restart syslogd

cd 
HOST_N="$(hostname -s)"

export LC_CTYPE="en_US.UTF-8"
xset r rate 150 50
xset b 0 0 0
xset s 600

xmodmap ~/.xmodmaprc.`hostname -s`

if  [ "${HOST_N}" = "dust" -o "${HOST_N}" = "sand" ]; then
	xclock -geometry 205x22+33+9 -strftime ' %F %TZ' &

elif  [ "${HOST_N}" = "bolt" ]; then
	xclock -face "DejaVu Sans Condensed-7" -geometry 210x19+32+9 -strftime ' %F %T %Z' &
	xset s off -dpms

elif  [ "${HOST_N}" = "taco" ]; then
	xinput set-prop "pointer:Goodix Capacitive TouchScreen" --type=float "Coordinate Transformation Matrix" 0 1 0 -1 0 1 0 0 1
	xrandr --output DSI-1 --rotate right
	xset s on
	xset +dpms
	xset +fp /usr/share/fonts/TTF
	xset +fp /usr/share/fonts/gsfonts
	xset +fp /usr/share/fonts/misc
	xset fp rehash
	xclock -geometry 148x16+27+8 -strftime ' %F %T %Z' &
	# XXX xidle
	# xsetroot -solid LightSkyBlue
	feh --bg-scale ~/backgrounds/ngr-carina-neb.jpg

elif  [ "${HOST_N}" = "socket" ]; then
	xinput --set-prop "TPPS/2 IBM TrackPoint" "libinput Accel Speed" 0.3

else
	xclock -geometry 190x16+27+8 -strftime ' %F %T %Z' &
fi

if  [ "${HOST_N}" = "taco" ]; then
	exec zsh -c 'fvwm3 |& logger -p local0.info -t "${$}"'
else
	"${HOME}"/scripts/earth_bg &
	xidle -program ~/xl_sel -timeout 512 &
	exec zsh -c 'fvwm2 |& logger -p local0.info -t "${$}"'
fi
