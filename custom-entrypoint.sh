#!/bin/bash
# Fake cgroup v1 structure for Java
mkdir -p /sys/fs/cgroup/memory /sys/fs/cgroup/cpu 2>/dev/null || true
# Execute original entrypoint
exec /entrypoint.sh "$@"
