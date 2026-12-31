#!/usr/bin/env bash
cd "$(dirname "$0")/.." && librelane --run-tag timing-analysis --overwrite --to OpenROAD.STAPostPNR config.yaml
