#!/usr/bin/env bash
cd "$(dirname "$0")/.." && librelane --run-tag placement --overwrite --to OpenROAD.DetailedPlacement config.yaml
