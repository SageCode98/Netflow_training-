BWA example mapping (clean release)
=================================

This directory contains a minimal, self-contained example to run BWA mapping
against the synthetic chr12 example data included in the training repository.

Contents
--------
- `example_mapping.nf` - Minimal Nextflow pipeline (single process) that
  indexes the reference and maps paired reads. Uses absolute path to `bwa`.
- `example_mapping.dsl2.nf` - DSL2-style Nextflow pipeline with `publishDir`
  that writes the final SAM to a stable output directory.
- `run_example.sh` - Small helper to run the pipeline with recommended flags.

How to use
----------
1. From the repository root, run the example (Nextflow must be installed):

   ./tools/bwa/release/run_example.sh

2. Outputs will be published to `tools/bwa/example_data/out/` by the DSL2
   pipeline. The simple example mapping will also produce an `aln.sam` under
   that folder.

Notes
-----
- The scripts use `/usr/local/bin/bwa` (the copy installed on the system).
  If you prefer to use a different `bwa` binary, edit the pipeline files and
  replace the absolute path accordingly.
