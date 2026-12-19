#!/usr/bin/env bash

###############################################################################
# Forwarder for the larch developer install script.
#
# The real script is maintained in the larch repository. GitHub Pages cannot
# issue HTTP redirects for individual files, so this downloads the current
# version and runs it, passing along all arguments. Do not add install steps
# here; edit envs/uv-dev.sh in the larch repository instead.
#
# Usage: curl -LsSf https://driftless.xyz/larch-dev.sh | bash -s -- [options]
###############################################################################

set -e

SCRIPT_URL="https://raw.githubusercontent.com/driftlesslabs/larch/main/envs/uv-dev.sh"

# Everything is in a function that is called on the last line, so that nothing
# runs if this file is only partially downloaded.
main() {
  # not local, so the exit trap can still see it
  SCRIPT_FILE=$(mktemp)
  trap 'rm -f "$SCRIPT_FILE"' EXIT

  # Download completely before running, so a failed or interrupted download
  # stops here instead of running part of the script.
  if ! curl -LsSf "$SCRIPT_URL" -o "$SCRIPT_FILE"; then
    echo "Could not download the larch install script from $SCRIPT_URL" >&2
    exit 1
  fi

  bash "$SCRIPT_FILE" "$@"
}

main "$@"
