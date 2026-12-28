#!/usr/bin/env bash
# From the published files to the page. The Norwegian results in results/ are only read, for comparison.
set -euo pipefail
cd "$(dirname "$0")"

python -m pip install -r requirements.txt
[ -d nordic-bikes ] || git clone --depth 1 https://github.com/meliharik/nordic-bikes

python -m bikelab.sources helsinki data
python -m bikelab.run helsinki --data data --context nordic-bikes/context --out results

python nordic-bikes/site/build.py --only helsinki --results results --out docs
python nordic-bikes/site/findings.py --page helsinki --docs docs --results results --out FINDINGS.md
