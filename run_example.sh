#!/usr/bin/env bash
set -euo pipefail

# Small helper to run the packaged example mapping pipeline
PIPELINE="$PWD/tools/bwa/release/example_mapping.nf"
OUTDIR="$PWD/tools/bwa/example_data/out"

mkdir -p "$OUTDIR"

echo "Running Nextflow pipeline: $PIPELINE"
nextflow run "$PIPELINE" -work-dir "$OUTDIR/work" -with-report "$OUTDIR/report.html" -with-trace "$OUTDIR/trace.txt"

echo "Outputs published to: $OUTDIR"
