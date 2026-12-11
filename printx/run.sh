#!/usr/bin/env bash
# Start D-Bus + Avahi (for DNS-SD), the Print X printer application, and make sure the
# "Print X" queue exists with the settings from the add-on options.
set -u

DATA="${DATA:-/data}"
OPTS="${DATA}/options.json"
APP="${APP:-printx-printer-app}"
NAME="Print X"

opt() { jq -r --arg k "$1" --arg d "$2" '.[$k] // $d' "${OPTS}" 2>/dev/null || echo "$2"; }

HOST="$(opt printer_host 192.168.4.1)"
CARTRIDGE="$(opt cartridge black)"
MARGINS="$(opt margins trim)"
SIZE="$(opt size actual)"
LOGLEVEL="$(opt log_level info)"

echo "[printx] printer ${HOST}, ${CARTRIDGE} cartridge, margins ${MARGINS}, size ${SIZE}"

if [ -z "${NO_AVAHI:-}" ]; then
  mkdir -p /run/dbus /run/avahi-daemon
  rm -f /run/dbus/pid /run/avahi-daemon/pid
  dbus-daemon --system --fork || echo "[printx] warning: dbus failed to start"
  avahi-daemon --daemonize --no-chroot || echo "[printx] warning: avahi failed to start (no auto-discovery)"
fi

mkdir -p "${DATA}/spool"
export PRINTX_STATE_DIR="${DATA}" PRINTX_HOSTS="${HOST}"

"${APP}" server -o server-port=8631 -o log-level="${LOGLEVEL}" \
  -o spool-directory="${DATA}/spool" -o log-file=- &
PID=$!

# wait until the server listens (don't call sub-commands before that: they would start a
# private server of their own)
for _ in $(seq 1 100); do
  (exec 3<>/dev/tcp/127.0.0.1/8631) 2>/dev/null && break
  kill -0 "${PID}" 2>/dev/null || { echo "[printx] server exited"; exit 1; }
  sleep 0.2
done

if ! "${APP}" printers 2>/dev/null | grep -qx "${NAME}"; then
  echo "[printx] adding printer '${NAME}' -> printx://${HOST}"
  "${APP}" add -d "${NAME}" -v "printx://${HOST}" -m printx
else
  "${APP}" modify -d "${NAME}" -v "printx://${HOST}"
fi
"${APP}" modify -d "${NAME}" -o printx-cartridge="${CARTRIDGE}" \
  -o printx-margins="${MARGINS}" -o printx-size="${SIZE}"
"${APP}" default -d "${NAME}" >/dev/null 2>&1 || true

echo "[printx] ready: ipp://<home-assistant>:8631/ipp/print/Print_X"
trap 'kill -TERM ${PID}; wait ${PID}' TERM INT
wait "${PID}"
