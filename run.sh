#!/usr/bin/env bash
# From the published files to the page. The Norwegian results in results/ are only read, for comparison.
set -euo pipefail
cd "$(dirname "$0")"

python -m pip install -r requirements.txt
[ -d nordic-bikes ] || git clone --depth 1 https://github.com/meliharik/nordic-bikes

python -m bikelab.sources helsinki data
python -m bikelab.run helsinki --data data --context nordic-bikes/context --out results
# results/spring_helsinki.json, the same forecast in early summer, is made in nordic-bikes

python nordic-bikes/site/make/city.py helsinki --data data --context nordic-bikes/context --results results
(cd nordic-bikes/site && npm ci && node build.mjs helsinki ../../docs)
python nordic-bikes/report/findings.py helsinki --results results --out FINDINGS.md
