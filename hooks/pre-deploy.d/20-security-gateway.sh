#!/usr/bin/env bash
# PLACEHOLDER hook: Security gateway check (SOW item a). pre-deploy hook. NOT connected: this file makes no network call and starts no server.
# A non-zero exit stops the deploy before anything is signed or published. Typical use: ask your security gateway to approve this change.
# Choice: KIT_HOOK_SECURITY_GATEWAY is skip (the default; also when unset or empty) or run. run stops here on purpose, because nothing is connected yet.
# Where your integration goes: replace the whole file (keep it executable). Read hooks/README.md first.
# It receives: KIT_HOOK_SECURITY_GATEWAY, KIT_CHANGE_TICKET (free text typed when the run was started, never validated), KIT_ENV, KIT_STAMP,
#   KIT_CONFIG_DIR (also the working directory), KIT_APPROVED_BY, KIT_PHASE, and KIT_SIGNING KIT_BUNDLE_SHA256 (as-published only).
NAME="Security gateway check"
case "${KIT_HOOK_SECURITY_GATEWAY:-skip}" in
  skip) echo "PLACEHOLDER: $NAME is not connected; skipped"; exit 0 ;;
  run)  echo "$NAME is not connected yet. It cannot run until you replace the placeholder with your integration (see hooks/README.md). Choose skip to continue." >&2; exit 1 ;;
  *)    echo "$NAME: KIT_HOOK_SECURITY_GATEWAY must be skip or run (got '${KIT_HOOK_SECURITY_GATEWAY}')." >&2; exit 1 ;;
esac
