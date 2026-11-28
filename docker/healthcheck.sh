#!/bin/sh
set -eu

chronyc -n tracking >/tmp/chrony-tracking 2>&1 || exit 1
awk '/^Leap status/{found=1; status=$4} END{exit(found && status=="Normal") ? 0 : 1}' \
    /tmp/chrony-tracking || exit 1

chronyc -n sources -n >/tmp/chrony-sources 2>&1 || exit 1
awk '
    NR > 2 {
        if ($1 == "^*" || $1 == "^+") good++
        if ($1 == "^?") bad++
    }
    END { exit(good >= 1 && bad == 0) ? 0 : 1 }
' /tmp/chrony-sources
