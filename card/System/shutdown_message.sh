#!/bin/sh
# Print the shutdown message for this session and keep the rotation going.
#
# Messages come from shutdown_message= lines in baseos.conf at the root of the
# card, used top to bottom and starting over after the last one. The rotation
# moves on only after Slot really powered the device off (Slot ends its
# session in Logs/ags-shutdown-trace.log with "poweroff:" lines), so restarts,
# crashes and a flat battery do not skip a message.
#
# Prints nothing when there are no messages; slot then says "Powering Down".
# launch_frontend.sh runs this just before slot and hands the result to slot
# in SLOT_SHUTDOWN_MESSAGE.

SD="${SLOT_ROOT:-/mnt/sdcard}"
CONF="${SHUTDOWN_MESSAGE_CONF:-$SD/baseos.conf}"
TRACE="${AGS_TRACE:-$SD/Logs/ags-shutdown-trace.log}"
STATE="${SHUTDOWN_MESSAGE_STATE:-$SD/Config/shutdown_message.state}"

[ -r "$CONF" ] || exit 0

messages() {
	awk '
		{ sub(/\r$/, ""); line = $0; sub(/^[ \t]+/, "", line) }
		line !~ /^shutdown_message[ \t]*=/ { next }
		{
			sub(/^shutdown_message[ \t]*=[ \t]*/, "", line)
			sub(/[ \t]+$/, "", line)
			if (length(line) >= 2 && line ~ /^".*"$/)
				line = substr(line, 2, length(line) - 2)
			if (line != "") print line
		}
	' "$CONF"
}

count="$(messages | wc -l | tr -d ' ')"
[ "${count:-0}" -gt 0 ] || exit 0

# The state file: line 1 = message number (from 0), line 2 = the power-off
# already counted (trace line number and text), so a relaunch never counts it twice.
index=0
seen=
fresh=1
if [ -f "$STATE" ]; then
	fresh=
	index="$(sed -n 1p "$STATE")"
	seen="$(sed -n 2p "$STATE")"
	case "$index" in '' | *[!0-9]*) index=0 ;; esac
fi

last="$(tail -n 1 "$TRACE" 2>/dev/null)"
case "$last" in
*" poweroff: "*)
	mark="$(wc -l < "$TRACE" | tr -d ' '):$last"
	if [ "$mark" != "$seen" ]; then
		# The first run only notes the power-off that came before it.
		[ -n "$fresh" ] || index=$((index + 1))
		seen="$mark"
	fi
	;;
esac
index=$((index % count))

new="$(printf '%s\n%s' "$index" "$seen")"
if [ "$new" != "$(cat "$STATE" 2>/dev/null)" ]; then
	printf '%s\n' "$new" > "$STATE.tmp" && mv -f "$STATE.tmp" "$STATE"
fi

messages | sed -n "$((index + 1))p"
