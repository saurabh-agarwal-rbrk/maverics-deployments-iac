#!/usr/bin/env bash
# PLACEHOLDER hook: CMDB update (SOW item a). post-deploy hook. NOT connected: this file makes no network call and starts no server.
# Runs after the deploy (also after a rollback; KIT_OUTCOME tells). A failure here does NOT undo anything: the config stays deployed and the result is reported as failed. Typical use: record the new config version in your CMDB.
# Choice: KIT_HOOK_CMDB is skip (the default; also when unset or empty) or run. run stops here on purpose, because nothing is connected yet.
# Where your integration goes: replace the whole file (keep it executable). Read hooks/README.md first.
# It receives: KIT_HOOK_CMDB, KIT_CHANGE_TICKET (free text typed when the run was started, never validated), KIT_ENV, KIT_STAMP,
#   KIT_CONFIG_DIR (also the working directory), KIT_APPROVED_BY, KIT_PHASE, KIT_OUTCOME (deployed, checks-failed or rolled-back), KIT_CHECKS_RESULT, KIT_SIGNING, KIT_BUNDLE_SHA256 (as-published only).
NAME="CMDB update"
case "${KIT_HOOK_CMDB:-skip}" in
  skip) echo "PLACEHOLDER: $NAME is not connected; skipped"; exit 0 ;;
  run)  echo "$NAME is not connected yet. It cannot run until you replace the placeholder with your integration (see hooks/README.md). Choose skip to continue." >&2; exit 1 ;;
  *)    echo "$NAME: KIT_HOOK_CMDB must be skip or run (got '${KIT_HOOK_CMDB}')." >&2; exit 1 ;;
esac
