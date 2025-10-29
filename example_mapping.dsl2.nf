#!/usr/bin/env nextflow
nextflow.enable.dsl=2

workflow {
    main()
}

process index_ref {
    tag 'index'
    input:
        path ref
    output:
        path "${ref}.*"
    script:
    """
    /usr/local/bin/bwa index ${ref}
    """
}

process map_reads {
    tag 'map'
    publishDir 'tools/bwa/example_data/out', mode: 'copy'
    input:
        path ref
        path r1
        path r2
    output:
        path 'aln_dsl2.sam'
    script:
    """
    /usr/local/bin/bwa mem ${ref} ${r1} ${r2} > aln_dsl2.sam
    """
}

workflow main {
    ref = file('tools/bwa/example_data/Mus_musculus.GRCm39.chr12.fa')
    r1  = file('tools/bwa/example_data/reads_1.fq')
    r2  = file('tools/bwa/example_data/reads_2.fq')

    index_ref(ref)
    map_reads(ref, r1, r2)
}
