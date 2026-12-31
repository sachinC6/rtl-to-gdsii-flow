#!/usr/bin/env bash
cd "$(dirname "$0")/.." && librelane --run-tag floorplanning --overwrite --to OpenROAD.Floorplan config.yaml
