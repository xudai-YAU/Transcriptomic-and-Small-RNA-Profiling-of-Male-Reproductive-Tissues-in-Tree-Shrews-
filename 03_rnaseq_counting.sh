#!/bin/bash
# 03_rnaseq_counting.sh
set -euo pipefail

ALIGN=results/02_rnaseq_alignment
COUNT=results/03_expression_matrix
GTF=reference/tree_shrew_v3.gtf
BED=reference/tree_shrew_v3.bed
mkdir -p ${COUNT}

ls ${ALIGN}/*.Aligned.sortedByCoord.out.bam > ${COUNT}/bam.list

# featureCounts
featureCounts \
  -T 8 \
  -p \
  -t exon \
  -g gene_id \
  -a ${GTF} \
  -o ${COUNT}/gene_counts.txt \
  ${ALIGN}/*.Aligned.sortedByCoord.out.bam

# samtools index + RSeQC
for bam in ${ALIGN}/*.Aligned.sortedByCoord.out.bam; do
    samtools index ${bam}
    base=$(basename ${bam} .Aligned.sortedByCoord.out.bam)
    read_distribution.py -i ${bam} -r ${BED} > ${COUNT}/${base}.read_distribution.txt
done
