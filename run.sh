#!/bin/bash
# Run a one-off Claude Code task in the sandbox
# Usage: ./run.sh "Your task description here"
#
# Cross-platform: Works on Linux and macOS (Docker Desktop runs Linux containers)

set -e

TASK="${1:-Describe what you see in the codebase}"

# Detect operating system
OS="$(uname -s)"

echo "Starting Claude sandbox with task: $TASK"
echo "Detected host OS: $OS"

# Docker Desktop for Mac runs Linux containers in a VM, so iptables works!
# The firewall script runs inside the container (Linux), not on the host.
echo "Using iptables firewall for network isolation..."
echo "Allowed: api.anthropic.com, github.com, registry.npmjs.org"
echo ""

docker compose run --rm claude bash -c \
    "sudo /usr/local/bin/init-firewall.sh && claude -p '$TASK' --dangerously-skip-permissions"
