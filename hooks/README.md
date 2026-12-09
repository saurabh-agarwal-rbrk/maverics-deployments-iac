# hooks/: the three integration placeholders

The pipeline has three places where it can ask your own systems for permission or tell them what happened. Today **none of them is connected**: each file in this folder is a placeholder that calls nothing (no server, no API, no network). It is here so the place for the integration exists, is visible in every run, and can be filled in later without changing the pipeline.

| Placeholder | File | When it runs | What your integration would do |
|---|---|---|---|
| Change ticket check | `pre-deploy.d/10-change-ticket.sh` | before anything is signed or published | look up the change ticket and refuse when it is not approved |
| Security gateway check | `pre-deploy.d/20-security-gateway.sh` | before anything is signed or published | ask your security gateway to approve the change |
| CMDB update | `post-deploy.d/90-cmdb.sh` | after the deploy | record the new config version in your CMDB |

## What you see when you start a run

Each placeholder has a choice with two values:

- **skip** (the default): the placeholder prints `PLACEHOLDER: <name> is not connected; skipped` and the deploy goes on.
- **run**: the placeholder stops with `<name> is not connected yet. It cannot run until you replace the placeholder with your integration (see hooks/README.md). Choose skip to continue.` A stopped pre-deploy hook means nothing was signed or published. A stopped post-deploy hook does not undo the deploy: the new config stays live and the run is reported as failed.

The run summary has a table with one row per placeholder (skipped, ran, not connected, or not reached). The optional **change ticket** text you can type when you start a run is shown in the summary as typed; nothing checks it.

## The interface (the same for every hook)

Executable files in `pre-deploy.d/` and `post-deploy.d/` run in file-name order. Files that are not executable are refused (a gate that is silently skipped is worse than none); `README*`, `*.md`, `*.disabled` and dot files are ignored. A non-zero exit of a pre-deploy hook stops the deploy.

Variables a hook receives: `KIT_ENV`, `KIT_STAMP`, `KIT_CONFIG_DIR` (also the working directory), `KIT_APPROVED_BY`, `KIT_PHASE`, `KIT_CHANGE_TICKET` (the free text, may be empty), `KIT_SIGNING`, `KIT_BUNDLE_SHA256` (as-published only), and in post-deploy hooks `KIT_OUTCOME` (`deployed`, `checks-failed`, `rolled-back`) and `KIT_CHECKS_RESULT`. The three choices arrive as `KIT_HOOK_CHANGE_TICKET`, `KIT_HOOK_SECURITY_GATEWAY` and `KIT_HOOK_CMDB`.

## How to replace a placeholder with your integration

1. Replace the file's content with your script (keep the name and the executable bit), or add a new file next to it and delete the placeholder.
2. Reach your system from the runner: the hook runs inside the kit container, so it needs `curl` or the client you use available there and its credentials passed in (a secret of the GitHub Environment, never a file in this repository).
3. Exit 0 to let the deploy continue, non-zero to stop it. Print one plain line saying why.
4. Merge the change through a pull request: this folder is covered by CODEOWNERS like the rest of the pipeline.

Until you do this, leave the choices on **skip**.
