#!/bin/bash
# 01_rnaseq_qc.sh
set -euo pipefail

RAW=raw_data/rnaseq
CLEAN=results/01_rnaseq_qc
mkdir -p ${CLEAN}

for fq1 in ${RAW}/*_1.fastq.gz; do
    fq2=${fq1/_1.fastq.gz/_2.fastq.gz}
    base=$(basename ${fq1} _1.fastq.gz)

    cutadapt \
      -q 20,20 \
      -m 20 \
      --max-n 5 \
      -o ${CLEAN}/${base}_1.clean.fastq.gz \
      -p ${CLEAN}/${base}_2.clean.fastq.gz \
      ${fq1} ${fq2} \
      > ${CLEAN}/${base}.cutadapt.log
done
