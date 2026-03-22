#!/bin/sh

set -eu

mkdir -p /var/lib/tailscale

start_forward() {
  listen_addr="$1"
  listen_port="$2"
  target_host="$3"
  target_port="$4"

  socat -d -d \
    "TCP-LISTEN:${listen_port},bind=${listen_addr},reuseaddr,fork,keepalive,nodelay" \
    "TCP:${target_host}:${target_port},keepalive,nodelay" \
    >"/var/lib/tailscale/socat-${listen_port}.log" 2>&1 &
}

# Add more forwards here if needed.
start_forward 0.0.0.0 12306 100.101.218.97 8317

exec /usr/local/bin/containerboot "$@"
