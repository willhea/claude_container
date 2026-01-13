#!/bin/bash
# Start an interactive Claude Code session in the sandbox
# Usage: ./interactive.sh
#
# Cross-platform: Works on Linux and macOS (Docker Desktop runs Linux containers)

set -e

# Detect operating system
OS="$(uname -s)"

echo "Starting interactive Claude sandbox..."
echo "Detected host OS: $OS"

# Docker Desktop for Mac runs Linux containers in a VM, so iptables works!
# The firewall script runs inside the container (Linux), not on the host.
echo "Using iptables firewall for network isolation..."
echo "Allowed: api.anthropic.com, github.com, registry.npmjs.org"
echo ""

docker compose run --rm claude bash -c \
    "sudo /usr/local/bin/init-firewall.sh && claude --dangerously-skip-permissions"
