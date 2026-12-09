# config/httpbin-proxy-dev

The Maverics configuration of the **httpbin-proxy-dev** environment: `maverics.json` (or `maverics.yaml`) and a `service-extensions/` folder,
exactly what is inside a Maverics config bundle. The pipeline packs this folder, adds the stamp, signs it with the httpbin-proxy-dev key and
publishes it to `s3://maverics-013795632552-dev/httpbin-proxy-dev/maverics.tar.gz`.

Everything that differs between environments should be an environment variable (`{{env.NAME}}`) or a secret (`<name>`), set in that
environment itself: the pipeline checks before every deployment that the names the config uses exist (`env-lists/httpbin-proxy-dev.list`).

Changes go in through a pull request. Merging does not deploy by itself unless `start.on_push` is on in pipeline.yaml; otherwise
use the "kit deploy (one environment)" workflow.
