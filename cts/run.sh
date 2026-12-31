#!/usr/bin/env bash
cd "$(dirname "$0")/.." && librelane --run-tag cts --overwrite --to OpenROAD.CTS config.yaml
