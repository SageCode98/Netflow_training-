#!/usr/bin/env nextflow
// Minimal example pipeline — single-step index + map (absolute bwa path)

params.ref = 'tools/bwa/example_data/Mus_musculus.GRCm39.chr12.fa'
params.reads1 = 'tools/bwa/example_data/reads_1.fq'
params.reads2 = 'tools/bwa/example_data/reads_2.fq'
params.outdir = 'tools/bwa/example_data/out'

process map_reads {
  publishDir params.outdir, mode: 'copy'
  output:
    path 'aln.sam'

  script:
  """
  /usr/local/bin/bwa index ${params.ref}
  /usr/local/bin/bwa mem ${params.ref} ${params.reads1} ${params.reads2} > aln.sam
  """
}

workflow {
  map_reads()
}
