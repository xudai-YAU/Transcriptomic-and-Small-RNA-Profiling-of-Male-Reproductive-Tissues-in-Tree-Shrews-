#!/bin/bash
# 02_rnaseq_alignment.sh
set -euo pipefail

CLEAN=results/01_rnaseq_qc
ALIGN=results/02_rnaseq_alignment
GENOME=reference/tree_shrew_star_index
mkdir -p ${ALIGN}

for fq1 in ${CLEAN}/*_1.clean.fastq.gz; do
    fq2=${fq1/_1.clean.fastq.gz/_2.clean.fastq.gz}
    base=$(basename ${fq1} _1.clean.fastq.gz)

    STAR \
      --runThreadN 8 \
      --genomeDir ${GENOME} \
      --readFilesIn ${fq1} ${fq2} \
      --readFilesCommand zcat \
      --alignEndsType EndToEnd \
      --outFilterIntronMotifs RemoveNoncanonicalUnannotated \
      --outSAMattributes All \
      --outSAMtype BAM SortedByCoordinate \
      --outFileNamePrefix ${ALIGN}/${base}.
done
