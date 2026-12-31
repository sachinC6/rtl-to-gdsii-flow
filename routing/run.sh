#!/usr/bin/env bash
cd "$(dirname "$0")/.." && librelane --run-tag routing --overwrite --to OpenROAD.DetailedRouting config.yaml
