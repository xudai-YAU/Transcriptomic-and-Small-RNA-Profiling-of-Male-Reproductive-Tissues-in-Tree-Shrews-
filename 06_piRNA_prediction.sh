#!/bin/bash
# 06_piRNA_prediction.sh
set -euo pipefail

IN=results/02_srnaseq_qc
OUT=results/07_piRNA
GENOME_INDEX=reference/tree_shrew_genome_bowtie
mkdir -p ${OUT}

for fq in ${IN}/*.filtered.fastq; do
    base=$(basename ${fq} .filtered.fastq)

    bowtie -v 0 -k 1 -S ${GENOME_INDEX} ${fq} > ${OUT}/${base}.sam 2> ${OUT}/${base}.bowtie.log
    samtools view -bS ${OUT}/${base}.sam | samtools sort -o ${OUT}/${base}.sorted.bam
    samtools index ${OUT}/${base}.sorted.bam
 pirat annotate -i ${OUT}/${base}.sorted.bam -g reference/tree_shrew_genome.fa -o ${OUT}/${base}_pirat
done
