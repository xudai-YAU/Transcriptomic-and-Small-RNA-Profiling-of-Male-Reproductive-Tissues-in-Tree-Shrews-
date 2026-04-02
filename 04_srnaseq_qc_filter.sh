#!/bin/bash
# 04_srnaseq_qc_filter.sh
set -euo pipefail

RAW=raw_data/srnaseq
OUT=results/02_srnaseq_qc
NONCODING=reference/noncoding_rna_bowtie_index
mkdir -p ${OUT}

for fq in ${RAW}/*.fastq.gz; do
    base=$(basename ${fq} .fastq.gz)

    cutadapt \
      -m 18 -M 35 \
      -o ${OUT}/${base}.clean.fastq.gz \
      ${fq} > ${OUT}/${base}.cutadapt.log

    bowtie \
      -v 0 -k 1 \
      --un ${OUT}/${base}.filtered.fastq \
      ${NONCODING} \
      -q ${OUT}/${base}.clean.fastq.gz \
      /dev/null \
      2> ${OUT}/${base}.bowtie_filter.log
done
