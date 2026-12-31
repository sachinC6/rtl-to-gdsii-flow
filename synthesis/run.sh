#!/usr/bin/env bash
cd "$(dirname "$0")/.." && librelane --run-tag synthesis --overwrite --to Yosys.Synthesis config.yaml
