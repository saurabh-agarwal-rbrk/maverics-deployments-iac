# Deployment httpbin-proxy

Environments: dev. Slots (one per environment, id `<deployment>-<environment>`): httpbin-proxy-dev.
Everything of this deployment is in this folder: `pipeline.yaml` (its environments, live locations, status URLs, approvers, targets), `config/`, `keys/`, `iam/`, `env-lists/`, `github-setup.sh`. Shared settings (repository, CI, runner, signing default) are in the root `pipeline.yaml`; the workflows are in the root `.github/workflows/` and need no change for this deployment.

What is left to do for this deployment, in this order (the root README has the detail of each step; paths there are under this folder):

1. Put the configuration of each environment in `deployments/httpbin-proxy/config/<env>/`.
2. AWS: create the IAM policy from each file in `iam/`, the role named under `live.role_arn`, and give it the trust policy `iam/trust-<slot>.json`.
3. `env-lists/<slot>.list`: fill from your cluster (`kit discover`, names only).
4. `kit keygen <slot> --out-dir deployments/httpbin-proxy/keys --repo saurabh-agarwal-rbrk/maverics-deployments-iac --print-secret-command gh`, commit `deployments/httpbin-proxy/keys/pipe-<slot>.pub.pem`, keep the private key out of git.
5. GitHub Environments of this deployment only: `scripts/github-setup.sh --deployment httpbin-proxy` (add `--apply` to run it).
6. CODEOWNERS: append the lines of `CODEOWNERS.fragment` to the root `CODEOWNERS` (a pull request that the pipeline owners review).
7. Check: `kit doctor --repo-dir . --env httpbin-proxy-dev` (one slot at a time, or all).
8. First run: Actions, "kit deploy (one environment)", deployment `httpbin-proxy`, an environment of the list above.
