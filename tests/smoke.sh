#!/usr/bin/env bash
# Smoke test for dgcosenza/frp.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Non-root UID/GID 10001, frps --version and frpc --version match EXPECTED_VERSION,
#      license notice present, config verification (`frps verify` + `frpc verify`), and
#      a live local end-to-end frps + frpc TCP tunnel forwarding HTTP traffic to the
#      embedded frps dashboard under --network none --read-only --cap-drop ALL.
#   2. Live default frps server startup + Docker HEALTHCHECK healthy under
#      --read-only --cap-drop ALL --security-opt no-new-privileges:true.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/frp:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-frp-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify rootless UID/GID 10001, versions, config verify, and live frps + frpc tunnel under --network none --read-only --cap-drop ALL"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "10001"
    test "$(id -g)" = "10001"

    FRPS_VER="$(frps --version | tr -d "\r\n")"
    FRPC_VER="$(frpc --version | tr -d "\r\n")"
    echo "frps=${FRPS_VER} frpc=${FRPC_VER}"
    if [ -n "${EXPECTED_VERSION}" ]; then
      test "$FRPS_VER" = "${EXPECTED_VERSION#v}"
      test "$FRPC_VER" = "${EXPECTED_VERSION#v}"
    else
      printf "%s\n" "$FRPS_VER" | grep -qE "^[0-9]+\.[0-9]+\.[0-9]+$"
      test "$FRPC_VER" = "$FRPS_VER"
    fi

    test -s /usr/share/doc/frp-notices/FRP-LICENSE
    frps verify -c /etc/frp/frps.toml

    cat > /tmp/frps.toml <<EOF
bindAddr = "127.0.0.1"
bindPort = 17000
webServer.addr = "127.0.0.1"
webServer.port = 17500
EOF

    cat > /tmp/frpc.toml <<EOF
serverAddr = "127.0.0.1"
serverPort = 17000
loginFailExit = true

[[proxies]]
name = "smoke-dashboard-tcp"
type = "tcp"
localIP = "127.0.0.1"
localPort = 17500
remotePort = 16000
EOF

    frps verify -c /tmp/frps.toml
    frpc verify -c /tmp/frpc.toml

    FRPS_PID=""
    FRPC_PID=""
    stop_procs() {
      [ -n "$FRPC_PID" ] && kill "$FRPC_PID" 2>/dev/null || true
      [ -n "$FRPS_PID" ] && kill "$FRPS_PID" 2>/dev/null || true
      wait 2>/dev/null || true
    }
    trap stop_procs EXIT

    frps -c /tmp/frps.toml > /tmp/frps.log 2>&1 &
    FRPS_PID=$!

    ready_srv=0
    for _ in $(seq 1 40); do
      if (exec 3<>/dev/tcp/127.0.0.1/17000 && exec 4<>/dev/tcp/127.0.0.1/17500) 2>/dev/null; then
        ready_srv=1
        break
      fi
      sleep 0.25
    done
    if [ "$ready_srv" -ne 1 ]; then
      cat /tmp/frps.log
      exit 1
    fi

    frpc -c /tmp/frpc.toml > /tmp/frpc.log 2>&1 &
    FRPC_PID=$!

    ready_tun=0
    for _ in $(seq 1 40); do
      if (exec 3<>/dev/tcp/127.0.0.1/16000) 2>/dev/null; then
        ready_tun=1
        break
      fi
      sleep 0.25
    done
    if [ "$ready_tun" -ne 1 ]; then
      cat /tmp/frps.log
      cat /tmp/frpc.log
      exit 1
    fi

    exec 5<>/dev/tcp/127.0.0.1/16000
    printf "GET /healthz HTTP/1.0\r\nHost: 127.0.0.1\r\n\r\n" >&5
    HEALTH_RESP="$(cat <&5)"
    exec 5<&- 5>&-
    printf "%s\n" "$HEALTH_RESP" | grep -qE "^HTTP/1\.[01] 200"

    exec 6<>/dev/tcp/127.0.0.1/16000
    printf "GET /static/ HTTP/1.0\r\nHost: 127.0.0.1\r\n\r\n" >&6
    DASH_RESP="$(cat <&6)"
    exec 6<&- 6>&-
    printf "%s\n" "$DASH_RESP" | grep -qE "^HTTP/1\.[01] 200"
    printf "%s\n" "$DASH_RESP" | grep -qi "<!DOCTYPE html"
  '

echo "== 2. Verify live default frps server + Docker HEALTHCHECK under --read-only --cap-drop ALL"
docker run -d --name "$NAME" \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  "$IMAGE"

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker exec "$NAME" id -u)" = "10001"
test "$(docker exec "$NAME" id -g)" = "10001"
echo "Smoke test passed."
